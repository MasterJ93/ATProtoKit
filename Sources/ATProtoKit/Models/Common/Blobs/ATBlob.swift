//
//  ATBlob.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-12.
//

/// A structure containing the binary contents of a blob in the AT Protocol.
///
/// When downloading a blob from a Personal Data Server (PDS), ATProtoKit returns an instance of
/// `ATBlob`, which contains the blob's contents and it's Content Identifier (CID). Depending on
/// the information available from the server, the blob may also contain its
/// associated ``BlobMetadata``.
///
/// The `Storage` genetic parameter determines how the binary contents are stored. You can use
/// `Data` from `Foundation`, or  `[UInt8]` values in environments where `Foundation` is
/// not available.
public struct ATBlob<Storage>: Sendable
    where Storage: RandomAccessCollection & Sendable,
      Storage.Element == UInt8 {

    /// The metadata associated with the blob, if available.
    public var metadata: BlobMetadata? {
        switch descriptor {
            case .metadata(let metadata):
                return metadata
            case .cid:
                return nil
        }
    }

    /// The Content Identifier (CID) associated with the blob.
    public var cid: String {
        switch descriptor {
            case .metadata(let metadata):
                return metadata.reference
            case .cid(let cid):
                return cid
        }
    }

    /// The MIME type associated with the blob, if available.
    public var mimeType: String? {
        return metadata?.mimeType
    }

    /// The complete binary contents of the blob.
    public let data: Storage

    /// The actual size of the binary contents in bytes.
    public var size: Int {
        return data.count
    }

    /// Initializes a blob using existing metadata.
    ///
    /// - Parameters:
    ///   - metadata: The metadata associated with the blob.
    ///   - data: The binary contents of the blob.
    public init(metadata: BlobMetadata, data: Storage) {
        self.descriptor = .metadata(metadata)
        self.data = data
    }

    /// Initializes a blob using available identifying information.
    ///
    /// - Parameters:
    ///   - cid: The Content Identifier (CID) associated with the blob.
    ///   - mimeType: The MIME type of the blob, if available.
    ///   - data: The binary contents of the blob.
    public init(cid: String, mimeType: String? = nil, data: Storage) {
        self.data = data

        // Construct metadata if the MIME type is available.
        if let mimeType, !mimeType.isEmpty {
            self.descriptor = .metadata(
                BlobMetadata(
                    reference: cid,
                    mimeType: mimeType,
                    size: data.count
                )
            )
        } else {
            // Retain the CID without fabricating missing metadata.
            self.descriptor = .cid(cid)
        }
    }

    /// The identifying information associated with the blob.
    private let descriptor: Descriptor

    /// Distinguishes blobs with and without complete metadata.
    private enum Descriptor: Sendable {

        /// A blob with complete metadata.
        case metadata(BlobMetadata)

        /// A blob with only an associated CID.
        case cid(String)
    }
}

extension ATBlob: Codable where Storage: Codable {

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // Decode the binary contents.
        self.data = try container.decode(Storage.self, forKey: .data)

        // Decode the available metadata.
        if let metadata = try container.decodeIfPresent(
            BlobMetadata.self,
            forKey: .metadata
        ) {
            // Prevent conflicting sources of identifying information.
            guard !container.contains(.cid) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .cid,
                    in: container,
                    debugDescription: "The CID is already provided by the blob metadata."
                )
            }

            self.descriptor = .metadata(metadata)
        } else {
            // Decode the CID when complete metadata is unavailable.
            self.descriptor = .cid(
                try container.decode(String.self, forKey: .cid)
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        // Encode the binary contents.
        try container.encode(data, forKey: .data)

        // Encode only the available identifying information.
        switch descriptor {
            case .metadata(let metadata):
                try container.encode(metadata, forKey: .metadata)
            case .cid(let cid):
                try container.encode(cid, forKey: .cid)
        }
    }

    enum CodingKeys: String, CodingKey {
        case metadata
        case cid
        case data
    }
}
