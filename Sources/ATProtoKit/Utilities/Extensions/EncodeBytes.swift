//
//  EncodeBytes.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation

extension KeyedDecodingContainer {

    /// Decodes a lexicon `bytes` value into a `Data` object.
    ///
    /// In JSON, the AT Protocol represents `bytes` values as an object with a single `$bytes` field,
    /// containing a base64-encoded string without padding.
    ///
    /// - Parameter key: The key associated with the `bytes` value.
    /// - Returns: A `Data` object if decoding is successful.
    /// - Throws: `DecodingError` if the key is missing or the value is invalid.
    public func decodeBytes(forKey key: Key) throws -> Data {
        let container = try self.nestedContainer(keyedBy: BytesCodingKeys.self, forKey: key)
        let base64String = try container.decode(String.self, forKey: .bytes)

        guard let data = Data(base64EncodedUnpadded: base64String) else {
            throw DecodingError.dataCorruptedError(forKey: key, in: self, debugDescription: "Invalid base64 value: \(base64String)")
        }
        return data
    }

    /// Decodes a lexicon `bytes` value (if it exists) into a `Data?` object.
    ///
    /// - Parameter key: The key associated with the `bytes` value.
    /// - Returns: A `Data?` object if decoding is successful or `nil` if the value is absent.
    /// - Throws: `DecodingError` if the key is present and the value is invalid.
    public func decodeBytesIfPresent(forKey key: Key) throws -> Data? {
        guard try self.contains(key) && !self.decodeNil(forKey: key) else {
            return nil
        }
        return try self.decodeBytes(forKey: key)
    }
}

extension KeyedEncodingContainer {

    /// Encodes a `Data` object as a lexicon `bytes` value.
    ///
    /// The value is encoded as an object with a single `$bytes` field, containing a base64-encoded
    /// string without padding.
    ///
    /// - Parameters:
    ///   - data: The `Data` object to encode.
    ///   - key: The key associated with the encoded value.
    /// - Throws: `EncodingError` if the value cannot be encoded.
    public mutating func encodeBytes(_ data: Data, forKey key: Key) throws {
        var container = self.nestedContainer(keyedBy: BytesCodingKeys.self, forKey: key)
        let base64String = data.base64EncodedString().trimmingCharacters(in: CharacterSet(charactersIn: "="))
        try container.encode(base64String, forKey: .bytes)
    }

    /// Encodes a `Data?` object as a lexicon `bytes` value (if the value exists).
    ///
    /// - Parameters:
    ///   - data: The optional `Data` object to encode.
    ///   - key: The key associated with the encoded value.
    /// - Throws: `EncodingError` if the value cannot be encoded.
    public mutating func encodeBytesIfPresent(_ data: Data?, forKey key: Key) throws {
        if let data {
            try self.encodeBytes(data, forKey: key)
        }
    }
}

/// The coding keys for a lexicon `bytes` value.
private enum BytesCodingKeys: String, CodingKey {

    /// The base64-encoded value.
    case bytes = "$bytes"
}

extension Data {

    /// Creates a `Data` object from a base64-encoded string that may not have padding.
    ///
    /// - Parameter base64String: The base64-encoded string.
    fileprivate init?(base64EncodedUnpadded base64String: String) {
        let remainder = base64String.count % 4
        let paddedString = remainder == 0 ? base64String : base64String + String(repeating: "=", count: 4 - remainder)
        self.init(base64Encoded: paddedString)
    }
}
