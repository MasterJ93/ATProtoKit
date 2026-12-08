//
//  AppBskyAgeassuranceBegin.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.AgeAssurance {

    /// A request body model for beginning the Age Assurance process for the user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Initiate Age Assurance for an account."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.begin`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/begin.json
    public struct BeginRequestBody: Sendable, Codable {

        /// The email address used to receive Age Assurance instructions.
        ///
        /// - Note: According to the AT Protocol specifications: "The user's email address to receive
        /// Age Assurance instructions."
        public let email: String

        /// The preferred language of the user account for the Age Assurance process.
        ///
        /// - Note: According to the AT Protocol specifications: "The user's preferred language for
        /// communication during the Age Assurance process."
        public let language: String

        /// The country code of the user account's location.
        ///
        /// - Note: According to the AT Protocol specifications: "An ISO 3166-1 alpha-2 code of the
        /// user's location."
        public let countryCode: String

        /// The region code of the user account's location. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "An optional ISO 3166-2 code of the
        /// user's region or state within the country."
        public let regionCode: String?

        public init(email: String, language: String, countryCode: String, regionCode: String? = nil) {
            self.email = email
            self.language = language
            self.countryCode = countryCode
            self.regionCode = regionCode
        }
    }
}
