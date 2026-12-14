//
//  ChatBskyConvoGetUnreadCounts.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Conversation {

    /// An output model for getting the number of unread conversations.
    ///
    /// - Note: According to the AT Protocol specifications: "Returns unread conversation counts
    /// for conversations that are unlocked, not muted, split by convo status. Direct convos are
    /// excluded when a block relationship exists between the actor and the other member, or when
    /// the other member's account is deleted or deactivated. Group convos are considered unread if
    /// they have unread join request counts."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.getUnreadCounts`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/getUnreadCounts.json
    public struct GetUnreadCountsOutput: Sendable, Codable {

        /// The number of unread accepted conversations.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of unread, unlocked
        /// accepted convos. Counts convos with unread messages and unread join requests. Capped at
        /// 100, where 100 means more than 99."
        public let unreadAcceptedConversations: Int

        /// The number of unread conversation requests.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of unread, unlocked request
        /// convos. Includes convos with unread messages, but not with unread join request, since
        /// only the owner of a group has join requests to read, and the group would necessarily be
        /// accepted. Capped at 100, where 100 means more than 99."
        public let unreadRequestConversations: Int

        enum CodingKeys: String, CodingKey {
            case unreadAcceptedConversations = "unreadAcceptedConvos"
            case unreadRequestConversations = "unreadRequestConvos"
        }
    }
}
