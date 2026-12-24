//
//  BlobMetadata.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-12.
//

/// A structure describing a blob referenced by a record in the AT Protocol.
///
/// Records store a reference to a blob alongside its MIME type and size. The binary contents of
/// the blob are stored separately on the account's Personal Data Server (PDS).
///
/// You can use the blob's Content Identifier (CID), together with the account's
/// decentralized identifier (DID), to download its contents.
///
/// `BlobMetadata` supports both modern and legacy blob representations. When encoding an
/// instance, ATProtoKit preserves the original representation.
public struct BlobMetadata: Sendable, Codable, Equatable, Hashable {

    /// The Content Identifier (CID) of the blob.
    ///
    /// The AT Protocol assembles the modern and legacy representations differently. For modern
    /// representations, they're stored in the `$link` property of the `ref` object. For legacy blobs, it
    /// will only be in a `cid` property.
    public let reference: String

    /// The MIME type of the blob, such as `image/jpeg` or `video/mp4`.
    public let mimeType: String

    /// The number of bytes declared by the blob. Optional.
    ///
    /// Legacy blobs do not declare a size.
    public var size: Int? {
        switch representation {
            case .modern(let size):
                return size
            case .legacy:
                return nil
        }
    }

    /// Determines whether the blob uses the legacy representation.
    public var isLegacy: Bool {
        switch representation {
            case .modern:
                return false
            case .legacy:
                return true
        }
    }

    /// The blob's representation.
    private let representation: Representation

    /// Distinguishes modern and legacy blob representations.
    private enum Representation: Sendable, Equatable, Hashable {

        /// The blob is the modern version.
        ///
        /// - Parameter size: The number of bytes of the blob.
        case modern(size: Int)

        /// The blob is the legacy version.
        case legacy
    }

    /// Initializes an instance of `BlobMetadata`.
    ///
    /// - Parameters:
    ///   - reference: The Content Identifier (CID) of the blob.
    ///   - mimeType: The MIME type of the blob.
    ///   - size: The number of bytes declared by the blob.
    public init(reference: String, mimeType: String, size: Int) {
        self.reference = reference
        self.mimeType = mimeType
        self.representation = .modern(size: size)
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // Decode the properties common to both representations.
        self.mimeType = try container.decode(String.self, forKey: .mimeType)

        // Determine which representation the blob uses.
        let isModern = container.contains(.type)
            || container.contains(.reference)
            || container.contains(.size)

        if isModern {
            let type = try container.decode(String.self, forKey: .type)

            // Ensure the discriminator identifies a blob.
            guard type == "blob" else {
                throw DecodingError.dataCorruptedError(
                    forKey: .type,
                    in: container,
                    debugDescription: "Expected the blob discriminator."
                )
            }

            // Reject mixtures of modern and legacy representations.
            guard !container.contains(.cid) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .cid,
                    in: container,
                    debugDescription: "A modern blob cannot contain a legacy CID property."
                )
            }

            // Decode the modern CID reference.
            let reference = try container.nestedContainer(
                keyedBy: ReferenceCodingKeys.self,
                forKey: .reference
            )

            self.reference = try reference.decode(String.self, forKey: .link)

            // Decode the declared size.
            self.representation = .modern(
                size: try container.decode(Int.self, forKey: .size)
            )
        } else {
            // Decode the historical representation.
            self.reference = try container.decode(String.self, forKey: .cid)
            self.representation = .legacy
        }

        // Validate the decoded metadata.
        do {
            try validate()
        } catch let error as ATBlobMetadataError {
            throw DecodingError.dataCorrupted(
                DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: error.rawValue,
                    underlyingError: error
                )
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        // Validate the metadata before encoding.
        do {
            try validate()
        } catch let error as ATBlobMetadataError {
            throw EncodingError.invalidValue(
                self,
                EncodingError.Context(
                    codingPath: encoder.codingPath,
                    debugDescription: error.rawValue,
                    underlyingError: error
                )
            )
        }

        var container = encoder.container(keyedBy: CodingKeys.self)

        // Both representations require a MIME type.
        try container.encode(self.mimeType, forKey: .mimeType)

        switch representation {
            case .modern(let size):
                try container.encode("blob", forKey: .type)
                try container.encode(size, forKey: .size)

                // TODO: Replace the nested reference with ATCIDLink.
                var reference = container.nestedContainer(
                    keyedBy: ReferenceCodingKeys.self,
                    forKey: .reference
                )

                try reference.encode(self.reference, forKey: .link)

            case .legacy:
                try container.encode(self.reference, forKey: .cid)
        }
    }

    enum CodingKeys: String, CodingKey {
        case type = "$type"
        case reference = "ref"
        case cid
        case mimeType
        case size
    }

    private enum ReferenceCodingKeys: String, CodingKey {
        case link = "$link"
    }

    /// Validates the structural properties of the blob metadata.
    ///
    /// - Throws: An ``ATBlobMetadataError`` if the metadata is invalid.
    private func validate() throws {
        guard !reference.isEmpty else {
            throw ATBlobMetadataError.emptyCID
        }

        guard !mimeType.isEmpty else {
            throw ATBlobMetadataError.emptyMIMEType
        }

        if let size, size < 0 {
            throw ATBlobMetadataError.negativeSize
        }
    }
}
