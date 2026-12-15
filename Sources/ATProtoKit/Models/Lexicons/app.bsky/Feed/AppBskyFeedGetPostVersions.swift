//
//  AppBskyFeedGetPostVersions.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-15.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.Feed {

    /// An output model for getting the version history of a post.
    ///
    /// - Note: According to the AT Protocol specifications: "Get the version history of a post.
    /// Only versions the AppView accepted as valid edits are included."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.getPostVersions`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/getPostVersions.json
    public struct GetPostVersionsOutput: Decodable, Sendable {

        /// The URI of the post.
        public let postURI: String

        /// An array of versions of the post, newest first.
        ///
        /// - Note: According to the AT Protocol specifications: "Versions of the post, newest first.
        /// Includes the current version, so an unedited post has a single entry. Each view
        /// describes the version at its CID: counts and viewer state are scoped to that CID,
        /// editedAt is when that version was indexed (absent on the original), and indexedAt is
        /// the original post's."
        public let versions: [PostViewDefinition]

        enum CodingKeys: String, CodingKey {
            case postURI = "uri"
            case versions
        }
    }
}
