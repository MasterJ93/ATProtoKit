//
//  ATBlobDownloading.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-12.
//

/// A protocol allowing to download blobs to the client.
///
/// Ideally, `Data` should be used for the blob's contents. However, for environments where
/// `Foundation` is unavailable, `[UInt8]` can be used instead.
public protocol ATBlobDownloading<Storage>: Sendable {

    /// Establishes the concrete binary representation used.
	associatedtype Storage: RandomAccessCollection & Sendable where Storage.Element == UInt8

	/// Retrieves the original contents of a blob.
    ///
    /// - Parameters:
    ///   - accountDID: The decentralized identifier (DID) of the blob's owner.
    ///   - cid: The Content Identifier (CID) of the blob.
    /// - Returns: An instance of `ATBlob` containing both the blob's contents and metadata.
    ///
    /// - Throws: An error if retrieving the blob's contents fails.
	func downloadBlob(from accountDID: String, cid: String) async throws -> ATBlob<Storage>
}

extension ATBlobDownloading {

    /// Retrieves a blob using existing metadata.
    ///
    /// - Parameters:
    ///   - accountDID: The decentralized identifier (DID) of the blob's owner.
    ///   - metadata: The blob's metadata.
    /// - Returns: An instance of `ATBlob` containing both the blob's contents and metadata.
    ///
    /// - Throws: An error if retrieving the blob's contents fails.
    public func downloadBlob(
        from accountDID: String,
        metadata: BlobMetadata
    ) async throws -> ATBlob<Storage> {
        return try await downloadBlob(
            from: accountDID,
            cid: metadata.reference
        )
    }
}
