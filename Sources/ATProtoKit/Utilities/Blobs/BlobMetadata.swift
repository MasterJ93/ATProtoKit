//
//  BlobMetadata.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-12.
//

/// The metadata of the blob.
public struct BlobMetadata: Sendable, Codable, Equatable, Hashable {

    /// The Content Identifier (CID) of the blob.
    public let cid: String

    /// The MIME type of the blob.
    public let mimeType: String

    /// The number of bytes of the blob. Optional.
    public var size: Int64? {
        switch representation {
            case .modern(let size):
                return size
            case .legacy:
                return nil
        }
    }

    /// Determines whether the blob is a legacy one.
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

    /// Distinguishes what version the blob is.
    private enum Representation: Sendable, Equatable, Hashable {

        /// The blob is the modern version.
        ///
        /// - Parameter size: The number of bytes of the blob.
        case modern(size: Int64)

        /// The blob is the legacy version.
        case legacy
    }

    /// Initializes an instance of `BlobMetadata`.
    ///
    /// - Parameters:
    ///   - cid: The Content Identifier (CID) of the blob.
    ///   - mimeType: The MIME type of the blob.
    ///   - size: The number of bytes of the blob. Optional.
    public init(cid: String, mimeType: String, size: Int64) {
        self.cid = cid
        self.mimeType = mimeType
        self.representation = .modern(size: size)
    }

    /// Initializes an instance of `BlobMetadata`, creating a legacy blob metadata.
    ///
    /// - Parameters:
    ///   - cid: The Content Identifier (CID) of the blob.
    ///   - mimeType: The MIME type of the blob.
    internal init(cid: String, mimeType: String) {
        self.cid = cid
        self.mimeType = mimeType
        self.representation = .legacy
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        let mimeType = try container.decode(String.self, forKey: .mimeType)

        let cid: String
        let size: Int64?

        let isModern = container.contains(.type) || container.contains(.reference) || container.contains(.size)
        if isModern {
            let type = try container.decode(String.self, forKey: .type)
            guard type == "blob" else {
                throw DecodingError.dataCorruptedError(
                    forKey: .type,
                    in: container,
                    debugDescription: "Expected the blob discriminator."
                )
            }

            // Modern blobs must not contain a legacy CID property.
            guard !container.contains(.cid) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .cid,
                    in: container,
                    debugDescription: "A modern blob cannot contain a legacy CID property."
                )
            }

            // Decode the nested CID reference, then decode the CID directly as a string.
            // TODO: Create an "ATCIDLink" struct for things like giving developers the option to validate CIDs, which replaces the nested reference.
            let reference = try container.nestedContainer(keyedBy: ReferenceCodingKeys.self, forKey: .reference)
            cid = try reference.decode(String.self, forKey: .link)

            size = try container.decode(Int64.self, forKey: .size)
        } else {
            // Historical blobs contain a string CID and no size.
            cid = try container.decode(String.self, forKey: .cid)
            size = nil
        }

        if let reason = Self.validationFailure(cid: cid, mimeType: mimeType, size: size) {
            throw DecodingError.dataCorrupted(
                .init(
                    codingPath: decoder.codingPath,
                    debugDescription: reason
                )
            )
        }

        self.cid = cid
        self.mimeType = mimeType

        if let size {
            self.representation = .modern(size: size)
        } else {
            self.representation = .legacy
        }
    }

    public func encode(to encoder: any Encoder) throws {
        // Reject invalid metadata before serialization.
        if let reason = Self.validationFailure(cid: cid, mimeType: mimeType, size: size) {
            throw EncodingError.invalidValue(
                self,
                .init(
                    codingPath: encoder.codingPath,
                    debugDescription: reason
                )
            )
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(mimeType, forKey: .mimeType)

        switch representation {
            case .modern(let size):
                try container.encode("blob", forKey: .type)

                // TODO: Create an "ATCIDLink" struct to replace the nested the encoding with making ATCIDLink be encoded directly instead.
                var reference = container.nestedContainer(keyedBy: ReferenceCodingKeys.self, forKey: .reference)
                try reference.encode(cid, forKey: .link)
                try container.encode(size, forKey: .size)
            case .legacy:
                try container.encode(cid, forKey: .cid)
        }
    }

    private enum CodingKeys: String, CodingKey {
        case type = "$type"
        case reference = "ref"
        case cid
        case mimeType
        case size
    }

    private enum ReferenceCodingKeys: String, CodingKey {
        case link = "$link"
    }

    /// Determines whether the supplied blob metadata is invalid.
    ///
    /// - Parameters:
    ///   - cid: The Content Identifier (CID) of the blob.
    ///   - mimeType: The MIME type of the blob.
    ///   - size: The size of the blob. Optional.
    /// - Returns: A description of the validation failure, or `nil` if the checks succeed.
    private static func validationFailure(cid: String, mimeType: String, size: Int64?) -> String? {
        // A blob must identify its contents.
        guard !cid.isEmpty else {
            return "The blob CID cannot be empty."
        }

        // A blob must declare its MIME type.
        guard !mimeType.isEmpty else {
            return "The blob MIME type cannot be empty."
        }

        // Modern blob sizes must be nonnegative.
        if let size, size < 0 {
            return "The blob size cannot be negative."
        }

        return nil
    }
}
