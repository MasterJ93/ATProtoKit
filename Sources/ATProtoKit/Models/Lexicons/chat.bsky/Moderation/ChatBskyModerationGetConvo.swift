//
//  ChatBskyModerationGetConvo.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Moderation {

    /// An output model for getting a conversation as a moderator.
    ///
    /// - Note: According to the AT Protocol specifications: "Gets an existing conversation by its
    /// ID, for moderation purposes. Does not require the requester to be a member of
    /// the conversation."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.moderation.getConvo`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/getConvo.json
    public struct GetConversationOutput: Sendable, Codable {

        /// The conversation itself.
        public let conversation: ChatBskyLexicon.Moderation.ConversationViewDefinition

        enum CodingKeys: String, CodingKey {
            case conversation = "convo"
        }
    }
}
