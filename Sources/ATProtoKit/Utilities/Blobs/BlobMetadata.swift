//
//  BlobMetadata.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-12.
//

/// The metadata of the blob.
public struct BlobMetadata: Sendable, Equatable {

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
    private enum Representation: Sendable {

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

    public static func == (lhs: borrowing BlobMetadata, rhs: borrowing BlobMetadata) -> Bool {
        return lhs.cid == rhs.cid
    }
}
