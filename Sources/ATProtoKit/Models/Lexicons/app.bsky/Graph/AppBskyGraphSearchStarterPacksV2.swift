//
//  AppBskyGraphSearchStarterPacksV2.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-13.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.Graph {

    /// An output model for the results of the v2 starter pack search query.
    ///
    /// - Note: According to the AT Protocol specifications: "Find starter packs matching
    /// search criteria. Does not require auth."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.searchStarterPacksV2`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/searchStarterPacksV2.json
    public struct SearchStarterPacksV2Output: Decodable, Sendable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// The estimated total number of matching hits. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Estimated total number of
        /// matching hits. May be rounded or truncated."
        public let hitsTotal: Int?

        /// An array of starter packs.
        public let starterPacks: [StarterPackViewDefinition]
    }
}
