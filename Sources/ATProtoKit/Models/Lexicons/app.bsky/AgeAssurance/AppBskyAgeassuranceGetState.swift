//
//  AppBskyAgeassuranceGetState.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.AgeAssurance {

    /// An output model for getting the Age Assurance state of the user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Returns server-computed Age Assurance
    /// state, if available, and any additional metadata needed to compute Age Assurance state
    /// client-side."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.getState`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/getState.json
    public struct GetStateOutput: Sendable, Codable {

        /// The Age Assurance state of the user account.
        public let state: AppBskyLexicon.AgeAssurance.StateDefinition

        /// The additional metadata needed to compute the Age Assurance state on the client.
        public let metadata: AppBskyLexicon.AgeAssurance.StateMetadataDefinition
    }
}
