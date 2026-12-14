//
//  ChatBskyModerationDefs.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Moderation {

    /// A definition model for a conversation view for moderation purposes.
    ///
    /// - Note: According to the AT Protocol specifications: "A view of a conversation for
    /// moderation purposes. Unlike chat.bsky.convo.defs#convoView, it does not include
    /// viewer-specific data (such as muted, unreadCount, status, lastMessage, lastReaction), since
    /// the requester is a moderator and not a member of the conversation. The member list is not
    /// included; use chat.bsky.moderation.getConvoMembers to list members."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/defs.json
    public struct ConversationViewDefinition: Sendable, Codable {

        /// The ID of the conversation.
        public let conversationID: String

        /// The revision of the conversation.
        public let revision: String

        /// The data specific to the kind of conversation. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Union field that has data
        /// specific to different kinds of convos."
        public let kind: KindUnion?

        enum CodingKeys: String, CodingKey {
            case conversationID = "id"
            case revision = "rev"
            case kind
        }

        // Unions
        /// A reference containing the list of conversation kinds.
        public enum KindUnion: ATUnionProtocol {

            /// A direct conversation.
            case directConversation(ChatBskyLexicon.Moderation.DirectConversationDefinition)

            /// A group conversation.
            case groupConversation(ChatBskyLexicon.Moderation.GroupConversationDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.moderation.defs#directConvo":
                        self = .directConversation(try ChatBskyLexicon.Moderation.DirectConversationDefinition(from: decoder))
                    case "chat.bsky.moderation.defs#groupConvo":
                        self = .groupConversation(try ChatBskyLexicon.Moderation.GroupConversationDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            /// Encodes the selected value while preserving its type and unknown fields.
            ///
            /// - Parameter encoder: The encoder that receives the value.
            /// - Throws: An error if the value cannot be encoded.
            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .directConversation(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.defs#directConvo", forKey: .type)
                        try value.encode(to: encoder)
                    case .groupConversation(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.defs#groupConvo", forKey: .type)
                        try value.encode(to: encoder)
                    case .unknown(_, let dictionary):
                        var container = encoder.singleValueContainer()
                        try container.encode(dictionary)
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }

    /// A definition model for a direct conversation for moderation purposes.
    ///
    /// - Note: According to the AT Protocol specifications: "Data specific to a direct
    /// conversation, for moderation purposes."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/defs.json
    public struct DirectConversationDefinition: Sendable, Codable {}

    /// A definition model for a group conversation for moderation purposes.
    ///
    /// - Note: According to the AT Protocol specifications: "Data specific to a group
    /// conversation, for moderation purposes. Unlike chat.bsky.convo.defs#groupConvo, it does not
    /// include viewer-specific data (such as unreadJoinRequestCount), since the requester is a
    /// moderator and not a member of the conversation."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/defs.json
    public struct GroupConversationDefinition: Sendable, Codable {

        /// The date and time the group conversation was created.
        public let createdAt: Date

        /// The join link of the group conversation. Optional.
        public let joinLink: ChatBskyLexicon.Group.JoinLinkViewDefinition?

        /// The number of pending join requests for the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of pending join
        /// requests for the group conversation. This information is only visible to the owner and
        /// to moderators. Capped at 21."
        public let joinRequestCount: Int

        /// The lock status of the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "The lock status of
        /// the conversation."
        public let lockStatus: ChatBskyLexicon.Conversation.ConversationLockStatusDefinition

        /// The number of members in the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of members in
        /// the group conversation."
        public let memberCount: Int

        /// The maximum number of members in the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "The maximum number of members
        /// allowed in the group conversation."
        public let memberLimit: Int

        /// The name of the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "The display name of the
        /// group conversation."
        public let name: String

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.joinLink = try container.decodeIfPresent(ChatBskyLexicon.Group.JoinLinkViewDefinition.self, forKey: .joinLink)
            self.joinRequestCount = try container.decode(Int.self, forKey: .joinRequestCount)
            self.lockStatus = try container.decode(ChatBskyLexicon.Conversation.ConversationLockStatusDefinition.self, forKey: .lockStatus)
            self.memberCount = try container.decode(Int.self, forKey: .memberCount)
            self.memberLimit = try container.decode(Int.self, forKey: .memberLimit)
            self.name = try container.decode(String.self, forKey: .name)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeDate(self.createdAt, forKey: .createdAt)
            try container.encodeIfPresent(self.joinLink, forKey: .joinLink)
            try container.encode(self.joinRequestCount, forKey: .joinRequestCount)
            try container.encode(self.lockStatus, forKey: .lockStatus)
            try container.encode(self.memberCount, forKey: .memberCount)
            try container.encode(self.memberLimit, forKey: .memberLimit)
            try container.encode(self.name, forKey: .name)
        }

        enum CodingKeys: String, CodingKey {
            case createdAt
            case joinLink
            case joinRequestCount
            case lockStatus
            case memberCount
            case memberLimit
            case name
        }
    }
}
