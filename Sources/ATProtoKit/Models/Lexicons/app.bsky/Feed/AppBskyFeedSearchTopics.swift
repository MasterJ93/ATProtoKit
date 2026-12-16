//
//  AppBskyFeedSearchTopics.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-15.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.Feed {

    /// The main data model definition for finding topic suggestions.
    public struct SearchTopics: Sendable, Codable {

        /// A view of a topic.
        ///
        /// - SeeAlso: This is based on the [`app.bsky.feed.searchTopics`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/searchTopics.json
        public struct TopicView: Sendable, Codable {

            /// The display value of the topic.
            ///
            /// - Note: According to the AT Protocol specifications: "The display value of the topic."
            public let value: String

            /// The total number of indexed posts that declared the topic.
            ///
            /// - Note: According to the AT Protocol specifications: "The total number of indexed posts
            /// that declared this topic."
            public let postCount: Int

            /// The number of posts that declared the topic within the recent count window.
            ///
            /// - Note: According to the AT Protocol specifications: "The number of posts that declared
            /// this topic within the recent count window."
            public let postCountWindow: Int
        }
    }

    /// An output model for finding topic suggestions.
    ///
    /// - Note: According to the AT Protocol specifications: "Find topic suggestions for a prefix
    /// search term. Expected use is for auto-completion during topic selection."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.searchTopics`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/searchTopics.json
    public struct SearchTopicsOutput: Decodable, Sendable {

        /// An array of topics.
        public let topics: [SearchTopics.TopicView]
    }
}
