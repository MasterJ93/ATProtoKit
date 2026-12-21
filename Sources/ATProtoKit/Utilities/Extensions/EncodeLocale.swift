//
//  EncodeLocale.swift
//
//
//  Created by Christopher Jr Riley on 2025-01-21.
//

import Foundation

/// A structure for formatting `Locale` objects as BCP 47 language tags.
///
/// Lexicon fields with the `language` format expect a BCP 47 language tag (such as `ja-JP`),
/// whereas `Locale.identifier` returns an ICU-style identifier (such as `ja_JP`).
internal struct CustomLocaleFormatter: Sendable {

    /// A shared, singleton instance for global access.
    internal static let shared = CustomLocaleFormatter()

    /// A private initializer for `CustomLocaleFormatter`.
    private init() {}

    /// Converts a `Locale` object to a BCP 47 language tag.
    ///
    /// - Parameter locale: The `Locale` object to format.
    /// - Returns: A BCP 47 language tag for the given `Locale` object, or `"und"` if the language is
    /// undetermined or malformed.
    internal func string(from locale: Locale) -> String {
        let candidate: String

        if #available(macOS 13, iOS 16, tvOS 16, watchOS 9, visionOS 1, *) {
            candidate = locale.identifier(.bcp47)
        } else {
            // This is a fallback for older Apple operating systems: builds the tag from the identifier's own
            // subtags so the script (such as `Hant`) is kept and region overrides (such as `@rg=jpzzzz`)
            // are not mistaken for the region.
            let components = Locale.components(fromIdentifier: locale.identifier)

            guard let languageCode = components[NSLocale.Key.languageCode.rawValue],
                  !languageCode.isEmpty else {
                return "und"
            }

            candidate = [
                languageCode,
                components[NSLocale.Key.scriptCode.rawValue],
                components[NSLocale.Key.countryCode.rawValue]
            ]
                .compactMap { $0?.isEmpty == false ? $0 : nil }
                .joined(separator: "-")
        }

        return Self.isValidBCP47Tag(candidate) ? candidate : "und"
    }

    /// Validates whether a string is a well-formed BCP 47 language tag per RFC 5646.
    ///
    /// Checks the full RFC 5646 ABNF grammar, including standard language tags (`langtag`),
    /// private-use tags (`x-...`), and grandfathered tags.
    ///
    /// - Parameter tag: The candidate language tag string to validate.
    /// - Returns: `true` if the tag conforms to RFC 5646 syntax; otherwise, `false`.
    internal static func isValidBCP47Tag(_ tag: String) -> Bool {
        let pattern = #"""
            ^(?:\
            (?:[A-Za-z]{2,3}(?:-[A-Za-z]{3}){0,3}|[A-Za-z]{4}|[A-Za-z]{5,8})\
            (?:-[A-Za-z]{4})?\
            (?:-(?:[A-Za-z]{2}|[0-9]{3}))?\
            (?:-(?:[A-Za-z0-9]{5,8}|[0-9][A-Za-z0-9]{3}))*\
            (?:-[0-9A-WY-Za-wy-z](?:-[A-Za-z0-9]{2,8})+)*\
            (?:-x(?:-[A-Za-z0-9]{1,8})+)?\
            |x(?:-[A-Za-z0-9]{1,8})+\

            |en-GB-oed|i-(?:ami|bnn|default|enochian|hak|klingon|lux|mingo|navajo|pwn|tao|tay|tsu)\
            |sgn-(?:BE-FR|BE-NL|CH-DE)\
            |art-lojban|cel-gaulish|no-(?:bok|nyn)|zh-(?:guoyu|hakka|min|min-nan|xiang)\
            )$
            """#

        return tag.range(of: pattern, options: [.regularExpression, .caseInsensitive]) != nil
    }
}

extension KeyedDecodingContainer {

    /// Decodes a non-optional `Locale` value from a string for the given key.
    ///
    /// Because `Locale`'s default `Decodable` conformance expects a keyed dictionary rather than
    /// a language tag string, use this method instead of `decode(_:forKey:)` when decoding
    /// Lexicon `language` fields.
    ///
    /// - Parameter key: The key that the decoded value is associated with.
    /// - Returns: A `Locale` initialized from the decoded identifier string.
    ///
    /// - Throws: `DecodingError.keyNotFound` if the key does not exist,
    ///   `DecodingError.valueNotFound` if the value is `null`, or
    ///   `DecodingError.typeMismatch` if the value is not a `String`.
    public func decodeLocale(forKey key: Key) throws -> Locale {
        let localeString = try self.decode(String.self, forKey: key)
        return Locale(identifier: localeString)
    }

    /// Decodes an optional `Locale` value from a string for the given key, if present.
    ///
    /// Because `Locale`'s default `Decodable` conformance expects a keyed dictionary rather than
    /// a language tag string, use this method instead of `decodeIfPresent(_:forKey:)` when
    /// decoding optional Lexicon `language` fields.
    ///
    /// - Parameter key: The key that the decoded value is associated with.
    /// - Returns: A `Locale` initialized from the decoded identifier string, or `nil` if the key
    ///   is missing or its value is `null`.
    ///
    /// - Throws: `DecodingError.typeMismatch` if the value is present and not a `String`.
    public func decodeLocaleIfPresent(forKey key: Key) throws -> Locale? {
        guard let localeString = try self.decodeIfPresent(String.self, forKey: key) else {
            return nil
        }

        return Locale(identifier: localeString)
    }

    /// Decodes an array of `Locale` values from an array of strings for the given key.
    ///
    /// Because `Locale`'s default `Decodable` conformance expects keyed dictionaries rather than
    /// language tag strings, use this method instead of `decode(_:forKey:)` when decoding
    /// arrays of Lexicon `language` fields.
    ///
    /// - Parameter key: The key that the decoded value is associated with.
    /// - Returns: An array of `Locale` values initialized from the decoded identifier strings.
    ///
    /// - Throws: `DecodingError.keyNotFound` if the key does not exist,
    ///   `DecodingError.valueNotFound` if the value is `null`, or
    ///   `DecodingError.typeMismatch` if the value is not an array of `String` values.
    public func decodeLocaleArray(forKey key: Key) throws -> [Locale] {
        let localeStringArray = try self.decode([String].self, forKey: key)
        return localeStringArray.map { Locale(identifier: $0) }
    }

    /// Decodes an optional array of `Locale` values from an array of strings for the given key,
    /// if present.
    ///
    /// Because `Locale`'s default `Decodable` conformance expects keyed dictionaries rather than
    /// language tag strings, use this method instead of `decodeIfPresent(_:forKey:)` when
    /// decoding optional arrays of Lexicon `language` fields.
    ///
    /// - Parameter key: The key that the decoded value is associated with.
    /// - Returns: An array of `Locale` values initialized from the decoded identifier strings,
    ///   or `nil` if the key is missing or its value is `null`.
    ///
    /// - Throws: `DecodingError.typeMismatch` if the value is present and not an array of
    ///   `String` values.
    public func decodeLocaleArrayIfPresent(forKey key: Key) throws -> [Locale]? {
        guard let localeStringArray = try self.decodeIfPresent([String].self, forKey: key) else {
            return nil
        }

        return localeStringArray.map { Locale(identifier: $0) }
    }
}
