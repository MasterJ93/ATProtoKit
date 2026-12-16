//
//  ATblob.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-12.
//

/// An AT Protocol-specific data type for blobs.
public struct ATBlob<Storage>: Sendable where Storage: RandomAccessCollection & Sendable, Storage.Element == UInt8 {

    /// The content identifier associated with the blob.
    public let cid: String

    /// The media type, if available.
    public let mimeType: String?

    /// The complete binary contents of the blob.
    public let data: Storage

    /// The actual size of the binary contents in bytes.
    public var size: Int64 {
        return Int64(data.count)
    }
}
