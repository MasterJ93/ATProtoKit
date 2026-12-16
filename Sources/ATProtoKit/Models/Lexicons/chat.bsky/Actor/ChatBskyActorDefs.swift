//
//  ChatBskyActorDefs.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-19.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Actor {

    /// A definition model for the role of a member within a group conversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.actor.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/actor/defs.json
    public enum MemberRoleDefinition: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

        /// The member is the owner of the group conversation.
        case owner

        /// The member is a standard member of the group conversation.
        case standard

        /// An unknown value that the object may contain.
        case unknown(String)

        public var rawValue: String {
            switch self {
                case .owner:
                    return "owner"
                case .standard:
                    return "standard"
                case .unknown(let value):
                    return value
            }
        }

        public init(rawValue: String) {
            switch rawValue {
                case "owner":
                    self = .owner
                case "standard":
                    self = .standard
                default:
                    self = .unknown(rawValue)
            }
        }
    }

    /// A definition model for a basic profile view.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.actor.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/chat/bsky/actor/defs.json
    public struct ProfileViewBasicDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the user.
        public let actorDID: String

        /// The unique handle of the user.
        public let actorHandle: String

        /// The display name of the user account. Optional.
        ///
        /// - Important: Current maximum length is 64 characters.
        public let displayName: String?

        /// The avatar image URL of the user's profile. Optional.
        public let avatarImageURL: URL?

        /// The associated profile view. Optional.
        public let associated: AppBskyLexicon.Actor.ProfileAssociatedDefinition?

        /// The list of metadata relating to the requesting account's relationship with the
        /// subject account. Optional.
        public let viewer: AppBskyLexicon.Actor.ViewerStateDefinition?

        /// An array of labels created by the user. Optional.
        public let labels: [ComAtprotoLexicon.Label.LabelDefinition]?

        /// Indicates whether the user account can no longer be a part of the conversations. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Set to true when the actor
        /// cannot actively participate in converations"
        public let isChatDisabled: Bool?

        /// The state of verification for the user account. Optional.
        public let verification: AppBskyLexicon.Actor.VerificationStateDefinition?

        /// The date and time the user account was created. Optional.
        public let createdAt: Date?

        /// The data specific to the kind of conversation the user account is a member of. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Union field that has data
        /// specific to different kinds of convos."
        public let kind: KindUnion?

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.actorDID = try container.decode(String.self, forKey: .actorDID)
            self.actorHandle = try container.decode(String.self, forKey: .actorHandle)
            self.displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
            self.avatarImageURL = try container.decodeIfPresent(URL.self, forKey: .avatarImageURL)
            self.associated = try container.decodeIfPresent(AppBskyLexicon.Actor.ProfileAssociatedDefinition.self, forKey: .associated)
            self.viewer = try container.decodeIfPresent(AppBskyLexicon.Actor.ViewerStateDefinition.self, forKey: .viewer)
            self.labels = try container.decodeIfPresent([ComAtprotoLexicon.Label.LabelDefinition].self, forKey: .labels)
            self.isChatDisabled = try container.decodeIfPresent(Bool.self, forKey: .isChatDisabled)
            self.verification = try container.decodeIfPresent(AppBskyLexicon.Actor.VerificationStateDefinition.self, forKey: .verification)
            self.createdAt = try container.decodeDateIfPresent(forKey: .createdAt)
            self.kind = try container.decodeIfPresent(KindUnion.self, forKey: .kind)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.actorDID, forKey: .actorDID)
            try container.encode(self.actorHandle, forKey: .actorHandle)
            try container.truncatedEncodeIfPresent(self.displayName, forKey: .displayName, upToCharacterLength: 64, upToByteLength: 640)
            try container.encodeIfPresent(self.avatarImageURL, forKey: .avatarImageURL)
            try container.encodeIfPresent(self.associated, forKey: .associated)
            try container.encodeIfPresent(self.viewer, forKey: .viewer)
            try container.encodeIfPresent(self.labels, forKey: .labels)
            try container.encodeIfPresent(self.isChatDisabled, forKey: .isChatDisabled)
            try container.encodeIfPresent(self.verification, forKey: .verification)
            try container.encodeDateIfPresent(self.createdAt, forKey: .createdAt)
            try container.encodeIfPresent(self.kind, forKey: .kind)
        }

        enum CodingKeys: String, CodingKey {
            case actorDID = "did"
            case actorHandle = "handle"
            case displayName
            case avatarImageURL = "avatar"
            case associated
            case viewer
            case labels
            case isChatDisabled = "chatDisabled"
            case verification
            case createdAt
            case kind
        }

        // Unions
        /// A reference containing the list of conversation member kinds.
        public indirect enum KindUnion: ATUnionProtocol {

            /// A member of a direct conversation.
            case directConversationMember(ChatBskyLexicon.Actor.DirectConversationMemberDefinition)

            /// A current member of a group conversation.
            case groupConversationMember(ChatBskyLexicon.Actor.GroupConversationMemberDefinition)

            /// A past member of a group conversation.
            case pastGroupConversationMember(ChatBskyLexicon.Actor.PastGroupConversationMemberDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.actor.defs#directConvoMember":
                        self = .directConversationMember(try ChatBskyLexicon.Actor.DirectConversationMemberDefinition(from: decoder))
                    case "chat.bsky.actor.defs#groupConvoMember":
                        self = .groupConversationMember(try ChatBskyLexicon.Actor.GroupConversationMemberDefinition(from: decoder))
                    case "chat.bsky.actor.defs#pastGroupConvoMember":
                        self = .pastGroupConversationMember(try ChatBskyLexicon.Actor.PastGroupConversationMemberDefinition(from: decoder))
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
                    case .directConversationMember(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.actor.defs#directConvoMember", forKey: .type)
                        try value.encode(to: encoder)
                    case .groupConversationMember(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.actor.defs#groupConvoMember", forKey: .type)
                        try value.encode(to: encoder)
                    case .pastGroupConversationMember(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.actor.defs#pastGroupConvoMember", forKey: .type)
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

    /// A definition model for a member of a direct conversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.actor.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/actor/defs.json
    public struct DirectConversationMemberDefinition: Sendable, Codable {}

    /// A definition model for a current member of a group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "A current group convo member."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.actor.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/actor/defs.json
    public struct GroupConversationMemberDefinition: Sendable, Codable {

        /// The user account that added the member. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Who added this member. Only
        /// present if the member was added (instead of joining via link)."
        public let addedBy: ChatBskyLexicon.Actor.ProfileViewBasicDefinition?

        /// The role of the member within the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "The member's role within this
        /// conversation. Only present in group conversation member lists."
        public let role: ChatBskyLexicon.Actor.MemberRoleDefinition
    }

    /// A definition model for a past member of a group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "A past group convo member."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.actor.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/actor/defs.json
    public struct PastGroupConversationMemberDefinition: Sendable, Codable {}
}
