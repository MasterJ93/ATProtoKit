//
//  AppBskyGraphGetFollows.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-19.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.Graph {

    /// The main data model definition for grabbing all of the accounts the user account follows.
    public struct GetFollows: Sendable, Codable {

        /// Determines the sort order of the follows.
        ///
        /// - Note: According to the AT Protocol specifications: "Sort order of the returned
        /// follows."
        ///
        /// - SeeAlso: This is based on the [`app.bsky.graph.getFollows`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/getFollows.json
        public enum Sort: String, Sendable, Codable {

            /// Indicates the results will be sorted by the latest follows.
            case latest

            /// Indicates the results will be sorted by the top follows.
            case top
        }
    }

    /// An output model for for grabbing all of the accounts the user account follows.
    ///
    /// - Note: According to the AT Protocol specifications: "Enumerates accounts which a specified
    /// account (actor) follows."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.getFollows`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/getFollows.json
    public struct GetFollowsOutput: Sendable, Codable {

        /// The user account itself.
        public let subject: AppBskyLexicon.Actor.ProfileViewDefinition

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of user accounts that the user account follows.
        public let follows: [AppBskyLexicon.Actor.ProfileViewDefinition]
        
        public init(subject: AppBskyLexicon.Actor.ProfileViewDefinition, cursor: String?, follows: [AppBskyLexicon.Actor.ProfileViewDefinition]) {
            self.subject = subject
            self.cursor = cursor
            self.follows = follows
        }
        
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.subject = try container.decode(AppBskyLexicon.Actor.ProfileViewDefinition.self, forKey: .subject)
            self.cursor = try container.decodeIfPresent(String.self, forKey: .cursor)
            self.follows = try container.decode([AppBskyLexicon.Actor.ProfileViewDefinition].self, forKey: .follows)
        }
        
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(self.subject, forKey: .subject)
            try container.encodeIfPresent(self.cursor, forKey: .cursor)
            try container.encode(self.follows, forKey: .follows)
        }
        
        enum CodingKeys: CodingKey {
            case subject
            case cursor
            case follows
        }
    }
}
