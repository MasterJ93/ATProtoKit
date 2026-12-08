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
struct CustomLocaleFormatter: Sendable {

    /// A shared, singleton instance for global access.
    static let shared = CustomLocaleFormatter()

    /// A private initializer to enforce singleton usage.
    private init() {}

    /// Converts a `Locale` object to a BCP 47 language tag.
    ///
    /// - Parameter locale: The `Locale` object to format.
    /// - Returns: A BCP 47 language tag for the given `Locale` object, or `und` if the language
    /// is undetermined.
    func string(from locale: Locale) -> String {
        if #available(macOS 13, iOS 16, tvOS 16, watchOS 9, *) {
            return locale.identifier(.bcp47)
        }

        // Builds the tag from the identifier's own subtags, so the script (such as `Hant`) is
        // kept and region overrides (such as `@rg=jpzzzz`) aren't mistaken for the region.
        let components = Locale.components(fromIdentifier: locale.identifier)

        guard let languageCode = components[NSLocale.Key.languageCode.rawValue] else {
            return "und"
        }

        return [
            languageCode,
            components[NSLocale.Key.scriptCode.rawValue],
            components[NSLocale.Key.countryCode.rawValue]
        ].compactMap { $0 }.joined(separator: "-")
    }
}

extension KeyedDecodingContainer {

    /// Decodes a non-optional `Locale` object.
    ///
    /// Given that `Locale` doesn't neatly decode from a JSON object, this is used as a replacement
    /// of `decode(_:forKey:)` specifically for `Locale` objects.
    ///
    /// - Parameter key: The key associated with the `Locale` object.
    /// - Returns: A `Locale` object if decoding is successful.
    ///
    /// - Throws: `DecodingError` if the key is missing.
    public func decodeLocale(forKey key: Key) throws -> Locale {
        let localeString = try self.decode(String.self, forKey: key)

        return Locale(identifier: localeString)

    }

    /// Decodes a non-optional `Locale` object.
    ///
    /// Given that `Locale` doesn't neatly decode from a JSON object, this is used as a replacement
    /// of `decodeIfPresent(_:forKey:)` specifically for `Locale?` objects.
    ///
    /// - Parameter key: The key associated with the `Locale` object.
    /// - Returns: A `Locale?` object if decoding is successful.
    ///
    /// - Throws: `DecodingError` if the key is missing.
    public func decodeLocaleIfPresent(forKey key: Key) throws -> Locale? {
        if let localeString = try? self.decodeIfPresent(String.self, forKey: key) {
            return Locale(identifier: localeString)
        }

        return nil
    }

    /// Decodes a non-optional `Locale`.
    ///
    /// Given that `Locale` doesn't neatly decode from a JSON object, this is used as a replacement
    /// of `decode(_:forKey:)` specifically for `[Locale]` objects.
    ///
    /// - Parameter key: The key associated with the `Locale` object.
    /// - Returns: A `[Locale]` object if decoding is successful.
    ///
    /// - Throws: `DecodingError` if the key is missing.
    public func decodeLocaleArray(forKey key: Key) throws -> [Locale] {
        let localeStringArray = try self.decode([String].self, forKey: key)

        return localeStringArray.map { Locale(identifier: $0) }
    }

    /// Decodes a non-optional `Locale` object.
    ///
    /// Given that `Locale` doesn't neatly decode from a JSON object, this is used as a replacement
    /// of `decodeIfPresent(_:forKey:)` specifically for `[Locale]?` objects.
    ///
    /// - Parameter key: The key associated with the `Locale` object.
    /// - Returns: A `[Locale]?` object if decoding is successful.
    ///
    /// - Throws: `DecodingError` if the key is missing.
    public func decodeLocaleArrayIfPresent(forKey key: Key) throws -> [Locale]? {
        if let localeStringArray = try? self.decodeIfPresent([String].self, forKey: key) {

            return localeStringArray.map { Locale(identifier: $0) }
        }

        return nil
    }
}
