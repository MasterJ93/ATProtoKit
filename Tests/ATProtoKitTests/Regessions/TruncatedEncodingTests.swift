//
//  TruncatedEncodingTests.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
import Testing
@testable import ATProtoKit

extension RegressionTests {

    /// `truncatedEncode` and `truncatedEncodeIfPresent` must apply each limit to the right target.
    ///
    /// `upToCharacterLength` and `upToByteLength` limit the number of characters and UTF-8 bytes
    /// of a `String`, or of each `String` in an array. `upToArrayLength` limits the number of
    /// items in an array.
    @Suite("Truncated Encoding Tests")
    struct TruncatedEncodingTests {

        /// A record that encodes each property with the matching truncation function.
        struct TruncatedRecord: Codable, Sendable {
            var string: String = ""
            var array: [Int] = []
            var strings: [String] = []
            var optionalString: String? = nil
            var optionalArray: [Int]? = nil
            var optionalStrings: [String]? = nil

            var characterLength: Int? = nil
            var byteLength: Int? = nil
            var arrayLength: Int? = nil

            enum CodingKeys: String, CodingKey {
                case string
                case array
                case strings
                case optionalString
                case optionalArray
                case optionalStrings
            }

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.truncatedEncode(
                    string,
                    forKey: .string,
                    upToCharacterLength: characterLength,
                    upToByteLength: byteLength
                )
                try container.truncatedEncode(array, forKey: .array, upToArrayLength: arrayLength)
                try container.truncatedEncode(
                    strings,
                    forKey: .strings,
                    upToCharacterLength: characterLength,
                    upToByteLength: byteLength,
                    upToArrayLength: arrayLength
                )
                try container.truncatedEncodeIfPresent(
                    optionalString,
                    forKey: .optionalString,
                    upToCharacterLength: characterLength,
                    upToByteLength: byteLength
                )
                try container.truncatedEncodeIfPresent(optionalArray, forKey: .optionalArray, upToArrayLength: arrayLength)
                try container.truncatedEncodeIfPresent(
                    optionalStrings,
                    forKey: .optionalStrings,
                    upToCharacterLength: characterLength,
                    upToByteLength: byteLength,
                    upToArrayLength: arrayLength
                )
            }
        }

        /// Encodes the record and decodes it back.
        private static func encoded(_ record: TruncatedRecord) throws -> TruncatedRecord {
            try JSONDecoder().decode(TruncatedRecord.self, from: JSONEncoder().encode(record))
        }

        @Test("truncatedEncode truncates a String", arguments: zip(
            [
                TruncatedRecord(string: "abcdef", characterLength: 3),
                TruncatedRecord(string: "あいうえお", byteLength: 7),
                TruncatedRecord(string: "aあいう", characterLength: 3, byteLength: 5),
                TruncatedRecord(string: "あいう", characterLength: 5, byteLength: 7),
                TruncatedRecord(string: "ab", characterLength: 3, byteLength: 3)
            ],
            ["abc", "あい", "aあ", "あい", "ab"]
        ))
        func truncatedEncodeString(record: TruncatedRecord, expected: String) throws {
            #expect(try Self.encoded(record).string == expected)
        }

        @Test("truncatedEncode truncates an Array", arguments: zip(
            [
                TruncatedRecord(array: [1, 2, 3, 4, 5], arrayLength: 3),
                TruncatedRecord(array: [1, 2], arrayLength: 3)
            ],
            [[1, 2, 3], [1, 2]]
        ))
        func truncatedEncodeArray(record: TruncatedRecord, expected: [Int]) throws {
            #expect(try Self.encoded(record).array == expected)
        }

        @Test("truncatedEncode truncates an Array of Strings", arguments: zip(
            [
                TruncatedRecord(strings: ["abcdef", "ghijkl"], characterLength: 3),
                TruncatedRecord(strings: ["あいう", "abc"], byteLength: 4),
                TruncatedRecord(strings: ["abc", "def", "ghi"], arrayLength: 2),
                TruncatedRecord(strings: ["aあいう", "bかきく", "cさしす"], characterLength: 3, byteLength: 5, arrayLength: 2),
                TruncatedRecord(strings: ["ab", "cd"], characterLength: 3, byteLength: 3, arrayLength: 3)
            ],
            [["abc", "ghi"], ["あ", "abc"], ["abc", "def"], ["aあ", "bか"], ["ab", "cd"]]
        ))
        func truncatedEncodeStringArray(record: TruncatedRecord, expected: [String]) throws {
            #expect(try Self.encoded(record).strings == expected)
        }

        @Test("truncatedEncodeIfPresent truncates a String if present", arguments: zip(
            [
                TruncatedRecord(optionalString: "aあいう", characterLength: 3, byteLength: 5),
                TruncatedRecord(optionalString: nil, characterLength: 3, byteLength: 5)
            ],
            ["aあ", nil] as [String?]
        ))
        func truncatedEncodeIfPresentString(record: TruncatedRecord, expected: String?) throws {
            #expect(try Self.encoded(record).optionalString == expected)
        }

        @Test("truncatedEncodeIfPresent truncates an Array if present", arguments: zip(
            [
                TruncatedRecord(optionalArray: [1, 2, 3, 4, 5], arrayLength: 3),
                TruncatedRecord(optionalArray: nil, arrayLength: 3)
            ],
            [[1, 2, 3], nil] as [[Int]?]
        ))
        func truncatedEncodeIfPresentArray(record: TruncatedRecord, expected: [Int]?) throws {
            #expect(try Self.encoded(record).optionalArray == expected)
        }

        @Test("truncatedEncodeIfPresent truncates an Array of Strings if present", arguments: zip(
            [
                TruncatedRecord(
                    optionalStrings: ["aあいう", "bかきく", "cさしす"],
                    characterLength: 3,
                    byteLength: 5,
                    arrayLength: 2
                ),
                TruncatedRecord(optionalStrings: nil, characterLength: 3, byteLength: 5, arrayLength: 2)
            ],
            [["aあ", "bか"], nil] as [[String]?]
        ))
        func truncatedEncodeIfPresentStringArray(record: TruncatedRecord, expected: [String]?) throws {
            #expect(try Self.encoded(record).optionalStrings == expected)
        }
    }
}
