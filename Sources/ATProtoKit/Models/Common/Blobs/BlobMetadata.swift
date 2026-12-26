//
//  BlobMetadata.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-12.
//

/// A structure describing a blob in the AT Protocol.
///
/// A record that references a blob contains its Content Identifier (CID), MIME type, and, when
/// available, its size. The account's Personal Data Server (PDS) stores the binary
/// contents separately.
///
/// To download a blob, use the Content Identifier (CID) and the account's
/// decentralized identifier (DID). Downloaded blobs also contain an instance of `BlobMetadata`,
/// accessible through ``ATBlob/metadata``.
///
/// `BlobMetadata` supports both modern and legacy blob representations. When encoding an
/// instance, ATProtoKit preserves the original representation.
///
/// For more information, see <doc:WorkingWithBlobs>.
public struct BlobMetadata: Sendable, Codable, Equatable, Hashable {

    /// The Content Identifier (CID) of the blob.
    ///
    /// The AT Protocol assembles the modern and legacy representations differently. For modern
    /// representations, they're stored in the `$link` property of the `ref` object. For legacy blobs, it
    /// will only be in a `cid` property.
    public let reference: String

    /// The MIME type of the blob, such as `image/jpeg` or `video/mp4`. Optional.
    ///
    /// A blob reference in a record requires a MIME type. However, a server may omit the `Content-Type`
    /// header when returning the binary contents of a blob. In that case, this property is `nil`.
    public let mimeType: String?

    /// The number of bytes declared by the blob. Optional.
    ///
    /// Legacy blobs do not declare a size.
    ///
    /// When decoding a record, ATProtoKit uses the size declared in the blob reference.
    /// Legacy blob references omit this information, in which case this property is `nil`.
    public var size: Int? {
        switch representation {
            case .modern(let size), .incomplete(let size):
                return size
            case .legacy:
                return nil
        }
    }

    /// Determines whether the blob uses the legacy representation.
    ///
    /// Legacy blob references contain a Content Identifier (CID) and MIME type, but omit the size of
    /// the blob.
    public var isLegacy: Bool {
        switch representation {
            case .modern, .incomplete:
                return false
            case .legacy:
                return true
        }
    }

    /// The blob's representation.
    private let representation: Representation

    /// Distinguishes the available representations of blob metadata.
    private enum Representation: Sendable, Equatable, Hashable {

        /// The blob is the modern version.
        ///
        /// - Parameter size: The number of bytes of the blob.
        case modern(size: Int)

        /// The blob is the legacy version.
        case legacy

        /// The metadata of a downloaded blob whose MIME type is unavailable.
        ///
        /// - Parameter size: The number of bytes of the blob.
        case incomplete(size: Int)
    }

    /// Initializes an instance of `BlobMetadata`.
    ///
    /// If you provide a nonempty MIME type, the initializer creates
    /// metadata using the modern blob representation.
    ///
    /// - Parameters:
    ///   - reference: The Content Identifier (CID) of the blob.
    ///   - mimeType: The MIME type of the blob. Optional.
    ///   - size: The number of bytes declared by the blob.
    public init(reference: String, mimeType: String?, size: Int) {
        self.reference = reference

        // Determine whether the MIME type is available.
        if let mimeType, !mimeType.isEmpty {
            self.mimeType = mimeType
            self.representation = .modern(size: size)
        } else {
            self.mimeType = nil
            self.representation = .incomplete(size: size)
        }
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
            // Decode the legacy representation.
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
            try validate(requiresMIMEType: true)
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
        try container.encode(mimeType, forKey: .mimeType)

        if let size {
            // Encode the modern representation.
            try container.encode("blob", forKey: .type)
            try container.encode(size, forKey: .size)

            // TODO: Replace the nested reference with ATCIDLink.
            var reference = container.nestedContainer(
                keyedBy: ReferenceCodingKeys.self,
                forKey: .reference
            )

            try reference.encode(self.reference, forKey: .link)
        } else {
            // Encode the legacy representation.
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
    /// - Parameter requiresMIMEType: Determines whether the metadata must contain a MIME type.
    /// Defaults to `false`.
    ///
    /// - Throws: An ``ATBlobMetadataError`` if the metadata is invalid.
    internal func validate(requiresMIMEType: Bool = false) throws {
        // Ensure the blob has a Content Identifier.
        guard !reference.isEmpty else {
            throw ATBlobMetadataError.emptyCID
        }

        // Ensure the MIME type is available when required.
        if requiresMIMEType, mimeType == nil {
            throw ATBlobMetadataError.incompleteMetadata
        }

        // Reject empty MIME types.
        if let mimeType, mimeType.isEmpty {
            throw ATBlobMetadataError.emptyMIMEType
        }

        // Ensure the declared size isn't negative.
        if let size, size < 0 {
            throw ATBlobMetadataError.negativeSize
        }
    }
}
