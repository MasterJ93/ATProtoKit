//
//  TruncatedEncoding.swift
//
//
//  Created by Christopher Jr Riley on 2024-01-25.
//

import Foundation

/// A protocol that defines a method for truncating an object.
public protocol Truncatable {

    /// Truncates the object to the specified length.
    ///
    /// - Parameter length: The maximum number of items the object can have.
    /// - Returns: The truncated object.
    func truncated(toLength length: Int) -> Self
}

extension KeyedEncodingContainer {

    /// Encodes a `String` to a container with truncation.
    ///
    /// This is used as a replacement of `encode(_:forKey:)` if the object needs to be truncated
    /// before it's encoded.
    ///
    /// - Parameters:
    ///   - value: The value to encode.
    ///   - key: The key to associate with the encoded value.
    ///   - characterLength: The maximum length of characters the `String` can have before
    ///   encoding. Optional. Defaults to `nil`.
    ///   - byteLength: The maximum length of UTF-8 bytes the `String` can have before encoding.
    ///   Optional. Defaults to `nil`.
    /// - Throws: `EncodingError.invalidValue` if the given value is invalid in the current context
    /// for this format.
    public mutating func truncatedEncode(
        _ value: String,
        forKey key: Key,
        upToCharacterLength characterLength: Int? = nil,
        upToByteLength byteLength: Int? = nil
    ) throws {
        // Validate the supplied truncation limits.
        try self.validateTruncationLimit(characterLength, forKey: key)
        try self.validateTruncationLimit(byteLength, forKey: key)

        let truncatedValue = Self.truncatedString(value, characterLength: characterLength, byteLength: byteLength)

        try encode(truncatedValue, forKey: key)
    }

    /// Encodes an `Array` to a container, truncating the number of items.
    ///
    /// This is used as a replacement of `encode(_:forKey:)` if the array needs to be truncated
    /// before it's encoded.
    ///
    /// - Parameters:
    ///   - value: The array to encode.
    ///   - key: The key to associate with the encoded value.
    ///   - arrayLength: The maximum length of items an `Array` can have before encoding. Optional.
    ///   Defaults to `nil`.
    /// - Throws: `EncodingError.invalidValue` if the given value is invalid in the current context
    /// for this format.
    public mutating func truncatedEncode<Element: Encodable>(
        _ value: [Element],
        forKey key: Key,
        upToArrayLength arrayLength: Int? = nil
    ) throws {
        // Validate the supplied array length limit.
        try self.validateTruncationLimit(arrayLength, forKey: key)

        var truncatedArray = value

        // Truncate the array if `upToArrayLength` is specified
        if let arrayLength = arrayLength {
            truncatedArray = Array(truncatedArray.prefix(arrayLength))
        }

        try encode(truncatedArray, forKey: key)
    }

    /// Encodes an `Array` of `String`s to a container, truncating the number of items and
    /// each item.
    ///
    /// This is used as a replacement of `encode(_:forKey:)` if the array needs to be truncated
    /// before it's encoded.
    ///
    /// - Parameters:
    ///   - value: The array to encode.
    ///   - key: The key to associate with the encoded value.
    ///   - characterLength: The maximum length of characters each `String` can have before
    ///   encoding. Optional. Defaults to `nil`.
    ///   - byteLength: The maximum length of UTF-8 bytes each `String` can have before encoding.
    ///   Optional. Defaults to `nil`.
    ///   - arrayLength: The maximum length of items an `Array` can have before encoding. Optional.
    ///   Defaults to `nil`.
    /// - Throws: `EncodingError.invalidValue` if the given value is invalid in the current context
    /// for this format.
    public mutating func truncatedEncode(
        _ value: [String],
        forKey key: Key,
        upToCharacterLength characterLength: Int? = nil,
        upToByteLength byteLength: Int? = nil,
        upToArrayLength arrayLength: Int? = nil
    ) throws {
        // Validate all supplied truncation limits.
        try self.validateTruncationLimit(characterLength, forKey: key)
        try self.validateTruncationLimit(byteLength, forKey: key)
        try self.validateTruncationLimit(arrayLength, forKey: key)

        var truncatedArray = value

        // Truncate the array if `upToArrayLength` is specified
        if let arrayLength = arrayLength {
            truncatedArray = Array(truncatedArray.prefix(arrayLength))
        }

        // Truncate each item in the array
        truncatedArray = truncatedArray.map {
            Self.truncatedString($0, characterLength: characterLength, byteLength: byteLength)
        }

        try encode(truncatedArray, forKey: key)
    }

    /// Encodes an optional `String` to a container with truncation if the value is present.
    ///
    /// This is used as a replacement of `encodeIfPresent(_:forKey:)` if the object needs to be
    /// truncated before it's encoded.
    ///
    /// - Parameters:
    ///   - value: The value to encode if present.
    ///   - key: The key to associate with the encoded value.
    ///   - characterLength: The maximum length of characters the `String` can have before
    ///   encoding. Optional. Defaults to `nil`.
    ///   - byteLength: The maximum length of UTF-8 bytes the `String` can have before encoding.
    ///   Optional. Defaults to `nil`.
    /// - Throws: `EncodingError.invalidValue` if the given value is invalid in the current context
    /// for this format.
    public mutating func truncatedEncodeIfPresent(
        _ value: String?,
        forKey key: Key,
        upToCharacterLength characterLength: Int? = nil,
        upToByteLength byteLength: Int? = nil
    ) throws {
        guard let value = value else { return }

        try truncatedEncode(value, forKey: key, upToCharacterLength: characterLength, upToByteLength: byteLength)
    }

    /// Encodes an optional `Array` to a container, truncating the number of items if the value
    /// is present.
    ///
    /// This is used as a replacement of `encodeIfPresent(_:forKey:)` if the array needs to be
    /// truncated before it's encoded.
    ///
    /// - Parameters:
    ///   - value: The array to encode if present.
    ///   - key: The key to associate with the encoded value.
    ///   - arrayLength: The maximum length of items an `Array` can have before encoding. Optional.
    ///   Defaults to `nil`.
    /// - Throws: `EncodingError.invalidValue` if the given value is invalid in the current context
    /// for this format.
    public mutating func truncatedEncodeIfPresent<Element: Encodable>(
        _ value: [Element]?,
        forKey key: Key,
        upToArrayLength arrayLength: Int? = nil
    ) throws {
        guard let value = value else { return }

        try truncatedEncode(value, forKey: key, upToArrayLength: arrayLength)
    }

    /// Encodes an optional `Array` of `String`s to a container, truncating the number of items
    /// and each item if the value is present.
    ///
    /// This is used as a replacement of `encodeIfPresent(_:forKey:)` if the array needs to be
    /// truncated before it's encoded.
    ///
    /// - Parameters:
    ///   - value: The array to encode if present.
    ///   - key: The key to associate with the encoded value.
    ///   - characterLength: The maximum length of characters each `String` can have before
    ///   encoding. Optional. Defaults to `nil`.
    ///   - byteLength: The maximum length of UTF-8 bytes each `String` can have before encoding.
    ///   Optional. Defaults to `nil`.
    ///   - arrayLength: The maximum length of items an `Array` can have before encoding. Optional.
    ///   Defaults to `nil`.
    /// - Throws: `EncodingError.invalidValue` if the given value is invalid in the current context
    /// for this format.
    public mutating func truncatedEncodeIfPresent(
        _ value: [String]?,
        forKey key: Key,
        upToCharacterLength characterLength: Int? = nil,
        upToByteLength byteLength: Int? = nil,
        upToArrayLength arrayLength: Int? = nil
    ) throws {
        guard let value = value else { return }

        try truncatedEncode(
            value,
            forKey: key,
            upToCharacterLength: characterLength,
            upToByteLength: byteLength,
            upToArrayLength: arrayLength
        )
    }

    /// Truncates a `String` to the given number of characters and UTF-8 bytes.
    ///
    /// The `String` is truncated by characters first, then cut at the last character boundary
    /// that fits within the number of UTF-8 bytes. A character is never split.
    ///
    /// - Parameters:
    ///   - value: The `String` to truncate.
    ///   - characterLength: The maximum length of characters. Optional.
    ///   - byteLength: The maximum length of UTF-8 bytes. Optional.
    /// - Returns: The truncated `String`.
    private static func truncatedString(_ value: String, characterLength: Int?, byteLength: Int?) -> String {
        var truncatedValue = value

        // Truncate the value if `upToCharacterLength` is specified
        if let characterLength = characterLength {
            truncatedValue = truncatedValue.truncated(toLength: characterLength)
        }

        // Truncate the value if `upToByteLength` is specified and the value exceeds it
        if let byteLength = byteLength, truncatedValue.utf8.count > byteLength {
            var endIndex = truncatedValue.utf8.index(truncatedValue.utf8.startIndex, offsetBy: byteLength)

            // Step back until the index is at the start of a character, so a character is never split
            while String.Index(endIndex, within: truncatedValue) == nil {
                endIndex = truncatedValue.utf8.index(before: endIndex)
            }

            truncatedValue = String(truncatedValue[..<endIndex])
        }

        return truncatedValue
    }

    /// Validates a truncation limit before applying it.
    ///
    /// - Parameters:
    ///   - limit: The maximum permitted length.
    ///   - key: The key associated with the encoded value.
    /// - Throws: `EncodingError.invalidValue` if the limit is negative.
    private func validateTruncationLimit(
        _ limit: Int?,
        forKey key: Key
    ) throws {
        // Reject negative limits while permitting nil and zero.
        if let limit, limit < 0 {
            throw EncodingError.invalidValue(
                limit,
                EncodingError.Context(
                    codingPath: self.codingPath + [key],
                    debugDescription: "A truncation limit cannot be negative."
                )
            )
        }
    }
}
