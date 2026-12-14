//
//  ChatBskyModerationGetConvos.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Moderation {

    /// An output model for getting conversations as a moderator.
    ///
    /// - Note: According to the AT Protocol specifications: "Gets existing conversations by their
    /// IDs, for moderation purposes. Does not require the requester to be a member of the
    /// conversations. Unknown IDs are silently omitted from the response."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.moderation.getConvos`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/getConvos.json
    public struct GetConversationsOutput: Sendable, Codable {

        /// An array of conversations.
        public let conversations: [ChatBskyLexicon.Moderation.ConversationViewDefinition]

        enum CodingKeys: String, CodingKey {
            case conversations = "convos"
        }
    }
}
