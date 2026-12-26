//
//  ATBlob.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-12.
//

/// A structure containing the binary contents and metadata of a blob in the AT Protocol.
///
/// When downloading a blob from a Personal Data Server (PDS), ATProtoKit returns an instance of
/// `ATBlob`. Accessing the blob's contents can be done through ``data`` and its metadata
/// through ``metadata``.
///
/// The `Storage` generic parameter determines how the binary contents are stored. You can use
/// `Data` from `Foundation` or `[UInt8]` values in environments where `Foundation` is unavailable.
///
/// For more information, see <doc:WorkingWithBlobs>.
public struct ATBlob<Storage>: Sendable, Codable
    where Storage: RandomAccessCollection & Sendable,
        Storage.Element == UInt8,
        Storage: Codable {

    /// The metadata associated with the blob.
    ///
    /// If the server didn't provide a MIME type when downloading the blob,
    /// ``BlobMetadata/mimeType`` is `nil`.
    public let metadata: BlobMetadata

    /// The complete binary contents of the blob.
    public let data: Storage

    /// Creates an instance of `ATBlob`, from an instance of `BlobMetadata`.
    ///
    /// Use this initializer if you already have the blob's metadata, such as when you've decoded a record
    /// that references the blob.
    ///
    /// - Parameters:
    ///   - metadata: The metadata associated with the blob.
    ///   - data: The binary contents of the blob.
    public init(metadata: BlobMetadata, data: Storage) {
        self.metadata = metadata
        self.data = data
    }

    /// Creates an instance of `ATBlob`.
    ///
    /// - Parameters:
    ///   - cid: The Content Identifier (CID) of the blob.
    ///   - mimeType: The MIME type of the blob. Defaults to `nil`.
    ///   - data: The binary contents of the blob.
    public init(cid: String, mimeType: String? = nil, data: Storage) {
        self.metadata = BlobMetadata(reference: cid, mimeType: mimeType, size: data.count)
        self.data = data
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // Decode the binary contents.
        let data = try container.decode(Storage.self, forKey: .data)

        // Decode the metadata when available.
        if let metadata = try container.decodeIfPresent(BlobMetadata.self, forKey: .metadata) {
            // Prevent conflicting sources of identifying information.
            guard !container.contains(.cid) else {
                throw DecodingError.dataCorruptedError(
                    forKey: .cid,
                    in: container,
                    debugDescription: "The CID is already provided by the blob metadata."
                )
            }

            self.init(metadata: metadata, data: data)
        } else {
            // Reconstruct the metadata using the available CID.
            let cid = try container.decode(String.self, forKey: .cid)

            self.init(cid: cid, data: data)

            // Validate metadata that wasn't decoded by BlobMetadata.
            do {
                try metadata.validate()
            } catch let error as ATBlobMetadataError {
                throw DecodingError.dataCorrupted(
                    DecodingError.Context(
                        codingPath: decoder.codingPath + [CodingKeys.cid],
                        debugDescription: error.rawValue,
                        underlyingError: error
                    )
                )
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        // Encode the binary contents.
        try container.encode(data, forKey: .data)

        // Encode the metadata when a MIME type is available.
        if metadata.mimeType != nil {
            try container.encode(metadata, forKey: .metadata)
        } else {
            // Validate the metadata before encoding the CID independently.
            do {
                try metadata.validate()
            } catch let error as ATBlobMetadataError {
                throw EncodingError.invalidValue(
                    metadata.reference,
                    EncodingError.Context(
                        codingPath: encoder.codingPath + [CodingKeys.cid],
                        debugDescription: error.rawValue,
                        underlyingError: error
                    )
                )
            }

            // Preserve the CID when the MIME type is unavailable.
            try container.encode(metadata.reference, forKey: .cid)
        }
    }

    enum CodingKeys: String, CodingKey {
        case metadata
        case cid
        case data
    }
}
