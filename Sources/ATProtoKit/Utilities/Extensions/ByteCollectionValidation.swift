//
//  ByteCollectionValidation.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-30.
//

extension Collection where Element == UInt8 {

    /// Determines whether the collection fits within the specified byte limit.
    ///
    /// - Parameter maximumByteCount: The maximum permitted number of bytes.
    /// - Returns: `true` if the collection contains no more than the maximum permitted number of bytes, or
    /// `false` if not.
    public func fitsByteLimit(_ maximumByteCount: Int) -> Bool {
        return count <= maximumByteCount
    }
}

extension KeyedEncodingContainer {

    /// Encodes a byte collection after validating its length.
    ///
    /// - Parameters:
    ///   - value: The byte collection to encode.
    ///   - key: The key to associate with the encoded value.
    ///   - byteLength: The maximum permitted number of bytes.
    /// - Throws: `EncodingError.invalidValue` if the byte length is negative or the collection exceeds the
    /// specified limit, or an error if encoding fails.
    public mutating func validatedEncode<Bytes: Collection & Encodable>(
        _ value: Bytes,
        forKey key: Key,
        upToByteLength byteLength: Int
    ) throws where Bytes.Element == UInt8 {
        guard byteLength >= 0 else {
            throw EncodingError.invalidValue(
                byteLength,
                EncodingError.Context(
                    codingPath: codingPath + [key],
                    debugDescription: "A byte length cannot be negative."
                )
            )
        }

        guard value.fitsByteLimit(byteLength) else {
            throw EncodingError.invalidValue(
                value,
                EncodingError.Context(
                    codingPath: codingPath + [key],
                    debugDescription: "The collection exceeds the maximum permitted length of \(byteLength) bytes."
                )
            )
        }

        try encode(value, forKey: key)
    }

    /// Encodes a byte collection if present after validating its length.
    ///
    /// - Parameters:
    ///   - value: The byte collection to encode. Optional.
    ///   - key: The key to associate with the encoded value.
    ///   - byteLength: The maximum permitted number of bytes.
    /// - Throws: An error if validation or encoding fails.
    public mutating func validatedEncodeIfPresent<Bytes: Collection & Encodable>(
        _ value: Bytes?,
        forKey key: Key,
        upToByteLength byteLength: Int
    ) throws where Bytes.Element == UInt8 {
        guard let value else { return }

        try validatedEncode(value, forKey: key, upToByteLength: byteLength)
    }
}
