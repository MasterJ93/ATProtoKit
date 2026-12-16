//
//  ChatBskyActorGetStatus.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Actor {

    /// An output model for getting the chat status of the user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Get the authenticated viewer's chat
    /// status: whether their account is chat-disabled and whether their group-membership additions
    /// are restricted to accounts they follow."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.actor.getStatus`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/actor/getStatus.json
    public struct GetStatusOutput: Sendable, Codable {

        /// Indicates whether the user account is disabled from chatting.
        ///
        /// - Note: According to the AT Protocol specifications: "True when the viewer's account is
        /// disabled and cannot actively participate in chat."
        public let isChatDisabled: Bool

        /// Indicates whether the user account can create group conversations.
        ///
        /// - Note: According to the AT Protocol specifications: "Whether the viewer's account is
        /// allowed to create group chats. New accounts are restricted from creating groups."
        public let canCreateGroups: Bool

        /// The maximum number of members in a group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "The maximum number of members
        /// allowed in a group conversation."
        public let groupMemberLimit: Int

        enum CodingKeys: String, CodingKey {
            case isChatDisabled = "chatDisabled"
            case canCreateGroups
            case groupMemberLimit
        }
    }
}
