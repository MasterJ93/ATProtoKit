//
//  ChatBskyConvoDefs.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-19.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Conversation {

    /// A definition model for a string declaring the kind of a conversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public enum ConversationKindDefinition: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

        /// A direct conversation.
        case direct

        /// A group conversation.
        case group

        /// An unknown value that the object may contain.
        case unknown(String)

        public var rawValue: String {
            switch self {
                case .direct:
                    return "direct"
                case .group:
                    return "group"
                case .unknown(let value):
                    return value
            }
        }

        public init(rawValue: String) {
            switch rawValue {
                case "direct":
                    self = .direct
                case "group":
                    self = .group
                default:
                    self = .unknown(rawValue)
            }
        }
    }

    /// A definition model for a string declaring the lock status of a conversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public enum ConversationLockStatusDefinition: Sendable, Codable, ExpressibleByStringLiteral {

        /// The conversation is unlocked.
        case unlocked

        /// The conversation is locked.
        case locked

        /// The conversation is permanently locked.
        case lockedPermanently

        /// An unknown value that the object may contain.
        case unknown(String)

        public var rawValue: String {
            switch self {
                case .unlocked:
                    return "unlocked"
                case .locked:
                    return "locked"
                case .lockedPermanently:
                    return "locked-permanently"
                case .unknown(let value):
                    return value
            }
        }

        public init(stringLiteral value: String) {
            self = .unknown(value)
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.singleValueContainer()
            let value = try container.decode(String.self)

            switch value {
                case "unlocked":
                    self = .unlocked
                case "locked":
                    self = .locked
                case "locked-permanently":
                    self = .lockedPermanently
                default:
                    self = .unknown(value)
            }
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(self.rawValue)
        }
    }

    /// A definition model for a conversation reference.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct ConversationReferenceDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the user account.
        public let actorDID: String

        /// The ID of the conversation.
        public let conversationID: String

        public init(actorDID: String, conversationID: String) {
            self.actorDID = actorDID
            self.conversationID = conversationID
        }

        enum CodingKeys: String, CodingKey {
            case actorDID = "did"
            case conversationID = "convoId"
        }
    }

    /// A definition model for a message reference.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct MessageReferenceDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the message.
        public let authorDID: String

        /// The ID of the message.
        public let messageID: String

        /// The ID of the conversation.
        public let conversationID: String

        enum CodingKeys: String, CodingKey {
            case authorDID = "did"
            case messageID = "messageId"
            case conversationID = "convoId"
        }
    }

    /// A definition model for a message.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct MessageInputDefinition: Sendable, Codable {

        /// The message text itself.
        ///
        /// - Important: Current maximum length is 1,000 characters.
        public let text: String

        /// An array of facets contained in the message's text. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Annotations of text (mentions,
        /// URLs, hashtags, etc)"
        public let facets: [AppBskyLexicon.RichText.Facet]?

        /// An embed for the message. Optional.
        public let embed: EmbedUnion?

        /// A reference to the message this message is replying to. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "If set, the message this message
        /// is replying to. The referenced message must be in the same convo."
        public let replyTo: ReplyReferenceDefinition?

        public init(text: String, facets: [AppBskyLexicon.RichText.Facet]? = nil, embed: EmbedUnion? = nil,
                    replyTo: ReplyReferenceDefinition? = nil) {
            self.text = text
            self.facets = facets
            self.embed = embed
            self.replyTo = replyTo
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.truncatedEncode(self.text, forKey: .text, upToCharacterLength: 1_000, upToByteLength: 10_000)
            try container.encodeIfPresent(self.facets, forKey: .facets)
            try container.encodeIfPresent(self.embed, forKey: .embed)
            try container.encodeIfPresent(self.replyTo, forKey: .replyTo)
        }

        enum CodingKeys: CodingKey {
            case text
            case facets
            case embed
            case replyTo
        }

        // Unions
        /// An embed for the message.
        public enum EmbedUnion: ATUnionProtocol {

            /// A record within the embed.
            case record(AppBskyLexicon.Embed.RecordDefinition)

            /// A join link within the embed.
            case joinLink(ChatBskyLexicon.Embed.JoinLinkDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.embed.record":
                        self = .record(try AppBskyLexicon.Embed.RecordDefinition(from: decoder))
                    case "chat.bsky.embed.joinLink":
                        self = .joinLink(try ChatBskyLexicon.Embed.JoinLinkDefinition(from: decoder))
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
                    case .record(let value):
                        try value.encode(to: encoder)
                    case .joinLink(let value):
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

    /// A definition model for a reply reference.
    ///
    /// - Note: According to the AT Protocol specifications: "A reference to another message within
    /// the same convo, used to indicate that a message is a reply to it."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct ReplyReferenceDefinition: Sendable, Codable {

        /// The ID of the message.
        public let messageID: String

        public init(messageID: String) {
            self.messageID = messageID
        }

        enum CodingKeys: String, CodingKey {
            case messageID = "messageId"
        }
    }

    /// A definition model for a message view.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct MessageViewDefinition: Sendable, Codable {

        /// The ID of the message.
        public let messageID: String

        /// The revision of the message.
        public let revision: String

        /// The message text itself.
        ///
        /// - Important: Current maximum length is 1,000 characters.
        public let text: String

        /// An array of facets contained in the message's text. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Annotations of text (mentions,
        /// URLs, hashtags, etc)"
        public let facets: [AppBskyLexicon.RichText.Facet]?

        /// An embed for the message. Optional.
        public let embed: EmbedUnion?

        /// An array of reactions. Optional.
        public let reactions: [ChatBskyLexicon.Conversation.ReactionViewDefinition]?

        /// The message this message is replying to. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "If set, the message this message
        /// is replying to. The full view of the referenced message is embedded so the client can
        /// render it inline. Only a single level is embedded: the embedded message will not itself
        /// have a populated 'replyTo' field even if it was also a reply."
        public let replyTo: ReplyToUnion?

        /// The sender of the message.
        public let sender: MessageViewSenderDefinition

        /// The date and time the message was seen.
        public let sentAt: Date

        public init(messageID: String, revision: String, text: String, facets: [AppBskyLexicon.RichText.Facet]?, embed: EmbedUnion?,
                    reactions: [ChatBskyLexicon.Conversation.ReactionViewDefinition]?, replyTo: ReplyToUnion? = nil,
                    sender: MessageViewSenderDefinition, sentAt: Date) {
            self.messageID = messageID
            self.revision = revision
            self.text = text
            self.facets = facets
            self.embed = embed
            self.reactions = reactions
            self.replyTo = replyTo
            self.sender = sender
            self.sentAt = sentAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.messageID = try container.decode(String.self, forKey: .messageID)
            self.revision = try container.decode(String.self, forKey: .revision)
            self.text = try container.decode(String.self, forKey: .text)
            self.facets = try container.decodeIfPresent([AppBskyLexicon.RichText.Facet].self, forKey: .facets)
            self.embed = try container.decodeIfPresent(EmbedUnion.self, forKey: .embed)
            self.reactions = try container.decodeIfPresent([ChatBskyLexicon.Conversation.ReactionViewDefinition].self, forKey: .reactions)
            self.replyTo = try container.decodeIfPresent(ReplyToUnion.self, forKey: .replyTo)
            self.sender = try container.decode(MessageViewSenderDefinition.self, forKey: .sender)
            self.sentAt = try container.decodeDate(forKey: .sentAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.messageID, forKey: .messageID)
            try container.encode(self.revision, forKey: .revision)
            try container.truncatedEncode(self.text, forKey: .text, upToCharacterLength: 1_000, upToByteLength: 10_000)
            try container.encodeIfPresent(self.facets, forKey: .facets)
            try container.encodeIfPresent(self.embed, forKey: .embed)
            try container.encodeIfPresent(self.reactions, forKey: .reactions)
            try container.encodeIfPresent(self.replyTo, forKey: .replyTo)
            try container.encode(self.sender, forKey: .sender)
            try container.encodeDate(self.sentAt, forKey: .sentAt)
        }

        public enum CodingKeys: String, CodingKey {
            case messageID = "id"
            case revision = "rev"
            case text
            case facets
            case embed
            case reactions
            case replyTo
            case sender
            case sentAt
        }

        // Unions
        /// An embed for the message.
        public enum EmbedUnion: ATUnionProtocol {

            /// A record within the embed.
            case recordView(AppBskyLexicon.Embed.RecordDefinition.View)

            /// A join link within the embed.
            case joinLinkView(ChatBskyLexicon.Embed.JoinLinkDefinition.View)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.embed.record", "app.bsky.embed.record#view":
                        self = .recordView(try AppBskyLexicon.Embed.RecordDefinition.View(from: decoder))
                    case "chat.bsky.embed.joinLink#view":
                        self = .joinLinkView(try ChatBskyLexicon.Embed.JoinLinkDefinition.View(from: decoder))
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
                    case .recordView(let value):
                        try value.encode(to: encoder)
                    case .joinLinkView(let value):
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

        /// A reference containing the list of messages being replied to.
        public indirect enum ReplyToUnion: ATUnionProtocol {

            /// A message view.
            case messageView(ChatBskyLexicon.Conversation.MessageViewDefinition)

            /// A deleted message view.
            case deletedMessageView(ChatBskyLexicon.Conversation.DeletedMessageViewDefinition)

            /// A placeholder for a message sent before the user account joined
            /// the group conversation.
            case messageBeforeUserJoinedGroupView(ChatBskyLexicon.Conversation.MessageBeforeUserJoinedGroupViewDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#messageView":
                        self = .messageView(try ChatBskyLexicon.Conversation.MessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#deletedMessageView":
                        self = .deletedMessageView(try ChatBskyLexicon.Conversation.DeletedMessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#messageBeforeUserJoinedGroupView":
                        self = .messageBeforeUserJoinedGroupView(try ChatBskyLexicon.Conversation.MessageBeforeUserJoinedGroupViewDefinition(from: decoder))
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
                    case .messageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#messageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .deletedMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#deletedMessageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .messageBeforeUserJoinedGroupView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#messageBeforeUserJoinedGroupView", forKey: .type)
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

    /// A definition model for a user account referred to by a system message.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageReferredUserDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the user account.
        public let actorDID: String

        enum CodingKeys: String, CodingKey {
            case actorDID = "did"
        }
    }

    /// A definition model for a system message view.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageViewDefinition: Sendable, Codable {

        /// The ID of the system message.
        public let messageID: String

        /// The revision of the system message.
        public let revision: String

        /// The date and time the system message was sent.
        public let sentAt: Date

        /// The data of the system message.
        public let data: DataUnion

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.messageID = try container.decode(String.self, forKey: .messageID)
            self.revision = try container.decode(String.self, forKey: .revision)
            self.sentAt = try container.decodeDate(forKey: .sentAt)
            self.data = try container.decode(DataUnion.self, forKey: .data)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.messageID, forKey: .messageID)
            try container.encode(self.revision, forKey: .revision)
            try container.encodeDate(self.sentAt, forKey: .sentAt)
            try container.encode(self.data, forKey: .data)
        }

        enum CodingKeys: String, CodingKey {
            case messageID = "id"
            case revision = "rev"
            case sentAt
            case data
        }

        // Unions
        /// A reference containing the list of system message data.
        public enum DataUnion: ATUnionProtocol {

            /// The data for a member being added to the group conversation.
            case addMember(ChatBskyLexicon.Conversation.SystemMessageDataAddMemberDefinition)

            /// The data for a member being removed from the group conversation.
            case removeMember(ChatBskyLexicon.Conversation.SystemMessageDataRemoveMemberDefinition)

            /// The data for a member joining the group conversation through a join link.
            case memberJoin(ChatBskyLexicon.Conversation.SystemMessageDataMemberJoinDefinition)

            /// The data for a member leaving the group conversation.
            case memberLeave(ChatBskyLexicon.Conversation.SystemMessageDataMemberLeaveDefinition)

            /// The data for the group conversation being locked.
            case lockConversation(ChatBskyLexicon.Conversation.SystemMessageDataLockConversationDefinition)

            /// The data for the group conversation being unlocked.
            case unlockConversation(ChatBskyLexicon.Conversation.SystemMessageDataUnlockConversationDefinition)

            /// The data for the group conversation being permanently locked.
            case lockConversationPermanently(ChatBskyLexicon.Conversation.SystemMessageDataLockConversationPermanentlyDefinition)

            /// The data for the group conversation's information being edited.
            case editGroup(ChatBskyLexicon.Conversation.SystemMessageDataEditGroupDefinition)

            /// The data for a join link being created.
            case createJoinLink(ChatBskyLexicon.Conversation.SystemMessageDataCreateJoinLinkDefinition)

            /// The data for a join link being edited.
            case editJoinLink(ChatBskyLexicon.Conversation.SystemMessageDataEditJoinLinkDefinition)

            /// The data for a join link being enabled.
            case enableJoinLink(ChatBskyLexicon.Conversation.SystemMessageDataEnableJoinLinkDefinition)

            /// The data for a join link being disabled.
            case disableJoinLink(ChatBskyLexicon.Conversation.SystemMessageDataDisableJoinLinkDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#systemMessageDataAddMember":
                        self = .addMember(try ChatBskyLexicon.Conversation.SystemMessageDataAddMemberDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataRemoveMember":
                        self = .removeMember(try ChatBskyLexicon.Conversation.SystemMessageDataRemoveMemberDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataMemberJoin":
                        self = .memberJoin(try ChatBskyLexicon.Conversation.SystemMessageDataMemberJoinDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataMemberLeave":
                        self = .memberLeave(try ChatBskyLexicon.Conversation.SystemMessageDataMemberLeaveDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataLockConvo":
                        self = .lockConversation(try ChatBskyLexicon.Conversation.SystemMessageDataLockConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataUnlockConvo":
                        self = .unlockConversation(try ChatBskyLexicon.Conversation.SystemMessageDataUnlockConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataLockConvoPermanently":
                        self = .lockConversationPermanently(try ChatBskyLexicon.Conversation.SystemMessageDataLockConversationPermanentlyDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataEditGroup":
                        self = .editGroup(try ChatBskyLexicon.Conversation.SystemMessageDataEditGroupDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataCreateJoinLink":
                        self = .createJoinLink(try ChatBskyLexicon.Conversation.SystemMessageDataCreateJoinLinkDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataEditJoinLink":
                        self = .editJoinLink(try ChatBskyLexicon.Conversation.SystemMessageDataEditJoinLinkDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataEnableJoinLink":
                        self = .enableJoinLink(try ChatBskyLexicon.Conversation.SystemMessageDataEnableJoinLinkDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageDataDisableJoinLink":
                        self = .disableJoinLink(try ChatBskyLexicon.Conversation.SystemMessageDataDisableJoinLinkDefinition(from: decoder))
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
                    case .addMember(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataAddMember", forKey: .type)
                        try value.encode(to: encoder)
                    case .removeMember(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataRemoveMember", forKey: .type)
                        try value.encode(to: encoder)
                    case .memberJoin(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataMemberJoin", forKey: .type)
                        try value.encode(to: encoder)
                    case .memberLeave(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataMemberLeave", forKey: .type)
                        try value.encode(to: encoder)
                    case .lockConversation(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataLockConvo", forKey: .type)
                        try value.encode(to: encoder)
                    case .unlockConversation(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataUnlockConvo", forKey: .type)
                        try value.encode(to: encoder)
                    case .lockConversationPermanently(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataLockConvoPermanently", forKey: .type)
                        try value.encode(to: encoder)
                    case .editGroup(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataEditGroup", forKey: .type)
                        try value.encode(to: encoder)
                    case .createJoinLink(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataCreateJoinLink", forKey: .type)
                        try value.encode(to: encoder)
                    case .editJoinLink(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataEditJoinLink", forKey: .type)
                        try value.encode(to: encoder)
                    case .enableJoinLink(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataEnableJoinLink", forKey: .type)
                        try value.encode(to: encoder)
                    case .disableJoinLink(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageDataDisableJoinLink", forKey: .type)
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

    /// A definition model for the system message data of a member being added to the group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating a user was
    /// added to the group convo."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataAddMemberDefinition: Sendable, Codable {

        /// The user account that was added.
        ///
        /// - Note: According to the AT Protocol specifications: "Current view of the member who was
        /// added."
        public let member: SystemMessageReferredUserDefinition

        /// The role the user account was added to the group conversation with.
        ///
        /// - Note: According to the AT Protocol specifications: "Role the user was added to the
        /// group with. The role from 'member' will reflect the current data, not historical."
        public let role: ChatBskyLexicon.Actor.MemberRoleDefinition

        /// The user account that added the member.
        public let addedBy: SystemMessageReferredUserDefinition
    }

    /// A definition model for the system message data of a member being removed from the group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating a user was
    /// removed from the group convo."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataRemoveMemberDefinition: Sendable, Codable {

        /// The user account that was removed.
        ///
        /// - Note: According to the AT Protocol specifications: "Current view of the member who was
        /// removed."
        public let member: SystemMessageReferredUserDefinition

        /// The user account that removed the member.
        public let removedBy: SystemMessageReferredUserDefinition
    }

    /// A definition model for the system message data of a member joining the group conversation through a join link.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating a user
    /// joined the group convo via join link."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataMemberJoinDefinition: Sendable, Codable {

        /// The user account that joined.
        ///
        /// - Note: According to the AT Protocol specifications: "Current view of the member who
        /// joined."
        public let member: SystemMessageReferredUserDefinition

        /// The role the user account joined the group conversation with.
        ///
        /// - Note: According to the AT Protocol specifications: "Role the user was added to the
        /// group with. The role from 'member' will reflect the current data, not historical."
        public let role: ChatBskyLexicon.Actor.MemberRoleDefinition

        /// The user account that approved the join request. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "If join link was configured to
        /// require approval, this will be set to who approved the request. Undefined if approval
        /// was not required."
        public let approvedBy: SystemMessageReferredUserDefinition?
    }

    /// A definition model for the system message data of a member leaving the group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating a user
    /// voluntarily left the group convo."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataMemberLeaveDefinition: Sendable, Codable {

        /// The user account that left.
        ///
        /// - Note: According to the AT Protocol specifications: "Current view of the member who
        /// left the group."
        public let member: SystemMessageReferredUserDefinition
    }

    /// A definition model for the system message data of the group conversation being locked.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating the group
    /// convo was locked."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataLockConversationDefinition: Sendable, Codable {

        /// The user account that locked the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Current view of the member who
        /// locked the group."
        public let lockedBy: SystemMessageReferredUserDefinition
    }

    /// A definition model for the system message data of the group conversation being unlocked.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating the group
    /// convo was unlocked."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataUnlockConversationDefinition: Sendable, Codable {

        /// The user account that unlocked the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Current view of the member who
        /// unlocked the group."
        public let unlockedBy: SystemMessageReferredUserDefinition
    }

    /// A definition model for the system message data of the group conversation being permanently locked.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating the group
    /// convo was locked permanently."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataLockConversationPermanentlyDefinition: Sendable, Codable {

        /// The user account that permanently locked the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Current view of the member who
        /// locked the group."
        public let lockedBy: SystemMessageReferredUserDefinition
    }

    /// A definition model for the system message data of the group conversation's information being edited.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating the group
    /// info was edited."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataEditGroupDefinition: Sendable, Codable {

        /// The name of the group conversation before the edit. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Group name that was replaced."
        public let oldName: String?

        /// The name of the group conversation after the edit. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Group name that replaced the old."
        public let newName: String?
    }

    /// A definition model for the system message data of a join link being created.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating the group
    /// join link was created."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataCreateJoinLinkDefinition: Sendable, Codable {}

    /// A definition model for the system message data of a join link being edited.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating the group
    /// join link was edited."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataEditJoinLinkDefinition: Sendable, Codable {}

    /// A definition model for the system message data of a join link being enabled.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating the group
    /// join link was enabled."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataEnableJoinLinkDefinition: Sendable, Codable {}

    /// A definition model for the system message data of a join link being disabled.
    ///
    /// - Note: According to the AT Protocol specifications: "System message indicating the group
    /// join link was disabled."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct SystemMessageDataDisableJoinLinkDefinition: Sendable, Codable {}

    /// A definition model for a deleted message view.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct DeletedMessageViewDefinition: Sendable, Codable {

        /// The ID of the message.
        public let messageID: String

        /// The revision of the message.
        public let revision: String

        /// The sender of the message.
        public let sender: MessageViewSenderDefinition

        /// The date and time the message was sent.
        public let sentAt: Date

        public init(messageID: String, revision: String, sender: MessageViewSenderDefinition, sentAt: Date) {
            self.messageID = messageID
            self.revision = revision
            self.sender = sender
            self.sentAt = sentAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.messageID = try container.decode(String.self, forKey: .messageID)
            self.revision = try container.decode(String.self, forKey: .revision)
            self.sender = try container.decode(MessageViewSenderDefinition.self, forKey: .sender)
            self.sentAt = try container.decodeDate(forKey: .sentAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.messageID, forKey: .messageID)
            try container.encode(self.revision, forKey: .revision)
            try container.encode(self.sender, forKey: .sender)
            try container.encodeDate(self.sentAt, forKey: .sentAt)
        }

        enum CodingKeys: String, CodingKey {
            case messageID = "id"
            case revision = "rev"
            case sender
            case sentAt
        }
    }

    /// A definition model for a placeholder of a message sent before the user account joined the
    /// group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "Placeholder embedded in place of a
    /// reply's parent message when that parent was sent before the viewer joined the group convo.
    /// The viewer has no access to that history, so no message data is carried."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct MessageBeforeUserJoinedGroupViewDefinition: Sendable, Codable {}

    /// A definition model for the message view's sender.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct MessageViewSenderDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the message.
        public let authorDID: String

        enum CodingKeys: String, CodingKey {
            case authorDID = "did"
        }
    }

    /// A definition model for reaction view.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct ReactionViewDefinition: Sendable, Codable {

        /// The value of the reaction.
        public let value: String

        /// The sender of the reaction.
        public let sender: ChatBskyLexicon.Conversation.ReactionViewSenderDefinition

        /// The date and time of the reaction.
        public let createdAt: Date

        public init(value: String, sender: ChatBskyLexicon.Conversation.ReactionViewSenderDefinition, createdAt: Date) {
            self.value = value
            self.sender = sender
            self.createdAt = createdAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.value = try container.decode(String.self, forKey: .value)
            self.sender = try container.decode(ChatBskyLexicon.Conversation.ReactionViewSenderDefinition.self, forKey: .sender)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.value, forKey: .value)
            try container.encode(self.sender, forKey: .sender)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
        }

        enum CodingKeys: CodingKey {
            case value
            case sender
            case createdAt
        }
    }

    /// A definition model for the sender of the reaction.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct ReactionViewSenderDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the user account that sent the reaction.
        public let did: String
    }

    /// A definition model for a view containing a message and reaction.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct MessageAndReactionViewDefinition: Sendable, Codable {

        /// The message itself.
        public let message: ChatBskyLexicon.Conversation.MessageViewDefinition

        /// The reaction attached to the message.
        public let reaction: ChatBskyLexicon.Conversation.ReactionViewDefinition
    }

    /// A definition model for a conversation view.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct ConversationViewDefinition: Sendable, Codable {

        /// The ID of the conversation.
        public let conversationID: String

        /// The revision of the conversation.
        public let revision: String

        /// An array of basic profile views within the conversation.
        public let members: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]

        /// The last message in the conversation. Optional.
        public let lastMessage: LastMessageUnion?

        /// The last reaction in the conversation. Optional.
        public let lastReaction: LastReactionUnion?

        /// Indicates whether the conversation is muted.
        public let isMuted: Bool

        /// The status of the conversation. Optional.
        public let status: Status?

        /// The number of messages that haven't been read.
        public let unreadCount: Int

        /// The data specific to the kind of conversation. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Union field that has data
        /// specific to different kinds of convos."
        public let kind: KindUnion?

        enum CodingKeys: String, CodingKey {
            case conversationID = "id"
            case revision = "rev"
            case members
            case lastMessage
            case lastReaction
            case isMuted = "muted"
            case status
            case unreadCount
            case kind
        }

        // Enums
        /// The status of the conversation.
        public enum Status: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

            /// The conversation is waiting to be accepted.
            case request

            /// The conversation has been accepted.
            case accepted

            /// An unknown value that the object may contain.
            case unknownValue(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .request:
                        return "request"
                    case .accepted:
                        return "accepted"
                    case .unknownValue(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "request":
                        self = .request
                    case "accepted":
                        self = .accepted
                    default:
                        self = .unknownValue(rawValue)
                }
            }
        }

        // Unions
        /// A reference containing the list of messages.
        public enum LastMessageUnion: ATUnionProtocol {

            /// A message view.
            case messageView(ChatBskyLexicon.Conversation.MessageViewDefinition)

            /// A deleted message view.
            case deletedMessageView(ChatBskyLexicon.Conversation.DeletedMessageViewDefinition)

            /// A system message view.
            case systemMessageView(ChatBskyLexicon.Conversation.SystemMessageViewDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#messageView":
                        self = .messageView(try ChatBskyLexicon.Conversation.MessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#deletedMessageView":
                        self = .deletedMessageView(try ChatBskyLexicon.Conversation.DeletedMessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageView":
                        self = .systemMessageView(try ChatBskyLexicon.Conversation.SystemMessageViewDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .messageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#messageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .deletedMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#deletedMessageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .systemMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .unknown(_, let dictionary):
                        var singleValueContainer = encoder.singleValueContainer()
                        try singleValueContainer.encode(dictionary)
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }

        /// A reference containing the list containing a message and reaction.
        public enum LastReactionUnion: ATUnionProtocol {

            /// A view containing a message and reaction.
            case messageAndReactionView(ChatBskyLexicon.Conversation.MessageAndReactionViewDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#messageAndReactionView":
                        self = .messageAndReactionView(try ChatBskyLexicon.Conversation.MessageAndReactionViewDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .messageAndReactionView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#messageAndReactionView", forKey: .type)
                        try value.encode(to: encoder)
                    case .unknown(_, let dictionary):
                        var singleValueContainer = encoder.singleValueContainer()
                        try singleValueContainer.encode(dictionary)
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }

        /// A reference containing the list of conversation kinds.
        public enum KindUnion: ATUnionProtocol {

            /// A direct conversation.
            case directConversation(ChatBskyLexicon.Conversation.DirectConversationDefinition)

            /// A group conversation.
            case groupConversation(ChatBskyLexicon.Conversation.GroupConversationDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#directConvo":
                        self = .directConversation(try ChatBskyLexicon.Conversation.DirectConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#groupConvo":
                        self = .groupConversation(try ChatBskyLexicon.Conversation.GroupConversationDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .directConversation(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#directConvo", forKey: .type)
                        try value.encode(to: encoder)
                    case .groupConversation(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#groupConvo", forKey: .type)
                        try value.encode(to: encoder)
                    case .unknown(_, let dictionary):
                        var singleValueContainer = encoder.singleValueContainer()
                        try singleValueContainer.encode(dictionary)
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }

    /// A definition model for a direct conversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct DirectConversationDefinition: Sendable, Codable {}

    /// A definition model for a group conversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct GroupConversationDefinition: Sendable, Codable {

        /// The date and time the group conversation was created.
        public let createdAt: Date

        /// The join link of the group conversation. Optional.
        public let joinLink: ChatBskyLexicon.Group.JoinLinkViewDefinition?

        /// The number of pending join requests for the group conversation. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of pending join
        /// requests for the group conversation. Only present for the owner. Capped at 21."
        public let joinRequestCount: Int?

        /// The lock status of the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "The lock status of
        /// the conversation."
        public let lockStatus: ConversationLockStatusDefinition

        /// Indicates whether the lock status is overridden by moderation.
        ///
        /// - Note: According to the AT Protocol specifications: "Whether the lock status is being
        /// forced by a moderation override (account inactivation or convo takedown) rather than
        /// the owner's own setting."
        public let isLockStatusOverriddenByModeration: Bool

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
        /// - Important: Current maximum length is 50 characters.
        ///
        /// - Note: According to the AT Protocol specifications: "The display name of the
        /// group conversation."
        public let name: String

        /// The number of unread join requests for the group conversation. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The number of unread join
        /// requests for the group conversation. Only present for the owner."
        public let unreadJoinRequestCount: Int?

        public init(createdAt: Date, joinLink: ChatBskyLexicon.Group.JoinLinkViewDefinition?, joinRequestCount: Int?,
                    lockStatus: ConversationLockStatusDefinition, isLockStatusOverriddenByModeration: Bool, memberCount: Int, memberLimit: Int,
                    name: String, unreadJoinRequestCount: Int?) {
            self.createdAt = createdAt
            self.joinLink = joinLink
            self.joinRequestCount = joinRequestCount
            self.lockStatus = lockStatus
            self.isLockStatusOverriddenByModeration = isLockStatusOverriddenByModeration
            self.memberCount = memberCount
            self.memberLimit = memberLimit
            self.name = name
            self.unreadJoinRequestCount = unreadJoinRequestCount
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.joinLink = try container.decodeIfPresent(ChatBskyLexicon.Group.JoinLinkViewDefinition.self, forKey: .joinLink)
            self.joinRequestCount = try container.decodeIfPresent(Int.self, forKey: .joinRequestCount)
            self.lockStatus = try container.decode(ConversationLockStatusDefinition.self, forKey: .lockStatus)
            self.isLockStatusOverriddenByModeration = try container.decode(Bool.self, forKey: .isLockStatusOverriddenByModeration)
            self.memberCount = try container.decode(Int.self, forKey: .memberCount)
            self.memberLimit = try container.decode(Int.self, forKey: .memberLimit)
            self.name = try container.decode(String.self, forKey: .name)
            self.unreadJoinRequestCount = try container.decodeIfPresent(Int.self, forKey: .unreadJoinRequestCount)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeDate(self.createdAt, forKey: .createdAt)
            try container.encodeIfPresent(self.joinLink, forKey: .joinLink)
            try container.encodeIfPresent(self.joinRequestCount, forKey: .joinRequestCount)
            try container.encode(self.lockStatus, forKey: .lockStatus)
            try container.encode(self.isLockStatusOverriddenByModeration, forKey: .isLockStatusOverriddenByModeration)
            try container.encode(self.memberCount, forKey: .memberCount)
            try container.encode(self.memberLimit, forKey: .memberLimit)
            try container.truncatedEncode(self.name, forKey: .name, upToCharacterLength: 50, upToByteLength: 500)
            try container.encodeIfPresent(self.unreadJoinRequestCount, forKey: .unreadJoinRequestCount)
        }

        enum CodingKeys: String, CodingKey {
            case createdAt
            case joinLink
            case joinRequestCount
            case lockStatus
            case isLockStatusOverriddenByModeration = "lockStatusModerationOverride"
            case memberCount
            case memberLimit
            case name
            case unreadJoinRequestCount
        }
    }

    /// A definition model for a log for beginning the coversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogBeginConversationDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
        }
    }

    /// A definition model for a log for accepting the conversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogAcceptConversationDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
        }
    }

    /// A definition model for a log for leaving the conversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogLeaveConversationDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
        }
    }

    /// A definition model for a log for muting a conversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogMuteConversationDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
        }
    }

    /// A definition model for a log for unmuting a conversation.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogUnmuteConversationDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
        }
    }

    /// A definition model for a log for creating a message.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogCreateMessageDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The message itself.
        public let message: MessageUnion

        /// An array of user accounts referred to in the message view. Optional.
        public let relatedProfiles: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]?

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
            case relatedProfiles
        }

        // Unions
        /// The message itself.
        public enum MessageUnion: ATUnionProtocol {

            /// A message view.
            case messageView(ChatBskyLexicon.Conversation.MessageViewDefinition)

            /// A deleted message view.
            case deletedMessageView(ChatBskyLexicon.Conversation.DeletedMessageViewDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#messageView":
                        self = .messageView(try ChatBskyLexicon.Conversation.MessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#deletedMessageView":
                        self = .deletedMessageView(try ChatBskyLexicon.Conversation.DeletedMessageViewDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .messageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#messageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .deletedMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#deletedMessageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .unknown(_, let dictionary):
                        var singleValueContainer = encoder.singleValueContainer()
                        try singleValueContainer.encode(dictionary)
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }

    /// A definition model for a log for deleting a message.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogDeleteMessageDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The message itself.
        public let message: MessageUnion

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
        }

        // Unions
        /// The message itself.
        public enum MessageUnion: ATUnionProtocol {

            /// A message view.
            case messageView(ChatBskyLexicon.Conversation.MessageViewDefinition)

            /// A deleted message view.
            case deletedMessageView(ChatBskyLexicon.Conversation.DeletedMessageViewDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#messageView":
                        self = .messageView(try ChatBskyLexicon.Conversation.MessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#deletedMessageView":
                        self = .deletedMessageView(try ChatBskyLexicon.Conversation.DeletedMessageViewDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .messageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#messageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .deletedMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#deletedMessageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .unknown(_, let dictionary):
                        var singleValueContainer = encoder.singleValueContainer()
                        try singleValueContainer.encode(dictionary)
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }

    /// A definition model for a log for reading a message.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogReadMessageDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The message itself.
        public let message: MessageUnion

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
        }

        // Unions
        /// The message itself.
        public enum MessageUnion: ATUnionProtocol {

            /// A message view.
            case messageView(ChatBskyLexicon.Conversation.MessageViewDefinition)

            /// A deleted message view.
            case deletedMessageView(ChatBskyLexicon.Conversation.DeletedMessageViewDefinition)

            /// A system message view.
            case systemMessageView(ChatBskyLexicon.Conversation.SystemMessageViewDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#messageView":
                        self = .messageView(try ChatBskyLexicon.Conversation.MessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#deletedMessageView":
                        self = .deletedMessageView(try ChatBskyLexicon.Conversation.DeletedMessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageView":
                        self = .systemMessageView(try ChatBskyLexicon.Conversation.SystemMessageViewDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .messageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#messageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .deletedMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#deletedMessageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .systemMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .unknown(_, let dictionary):
                        var singleValueContainer = encoder.singleValueContainer()
                        try singleValueContainer.encode(dictionary)
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }

    /// A definition model for a log for adding a reaction.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogAddReactionViewDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The message itself.
        public let message: MessageUnion

        /// The reaction itself.
        public let reaction: ChatBskyLexicon.Conversation.ReactionViewDefinition

        /// An array of user accounts referred to in the message and reaction views. Optional.
        public let relatedProfiles: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]?

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
            case reaction
            case relatedProfiles
        }

        // Unions
        /// The message itself.
        public enum MessageUnion: ATUnionProtocol {

            /// A message view.
            case messageView(ChatBskyLexicon.Conversation.MessageViewDefinition)

            /// A deleted message view.
            case deletedMessageView(ChatBskyLexicon.Conversation.DeletedMessageViewDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#messageView":
                        self = .messageView(try ChatBskyLexicon.Conversation.MessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#deletedMessageView":
                        self = .deletedMessageView(try ChatBskyLexicon.Conversation.DeletedMessageViewDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .messageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#messageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .deletedMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#deletedMessageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .unknown(_, let dictionary):
                        var singleValueContainer = encoder.singleValueContainer()
                        try singleValueContainer.encode(dictionary)
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }

    /// A definition model for a log for removing a reaction.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogRemoveReactionDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The message itself.
        public let message: MessageUnion

        /// The reaction itself.
        public let reaction: ChatBskyLexicon.Conversation.ReactionViewDefinition

        /// An array of user accounts referred to in the message and reaction views. Optional.
        public let relatedProfiles: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]?

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
            case reaction
            case relatedProfiles
        }

        // Unions
        /// The message itself.
        public enum MessageUnion: ATUnionProtocol {

            /// A message view.
            case messageView(ChatBskyLexicon.Conversation.MessageViewDefinition)

            /// A deleted message view.
            case deletedMessageView(ChatBskyLexicon.Conversation.DeletedMessageViewDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#messageView":
                        self = .messageView(try ChatBskyLexicon.Conversation.MessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#deletedMessageView":
                        self = .deletedMessageView(try ChatBskyLexicon.Conversation.DeletedMessageViewDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .messageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#messageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .deletedMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#deletedMessageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .unknown(_, let dictionary):
                        var singleValueContainer = encoder.singleValueContainer()
                        try singleValueContainer.encode(dictionary)
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }

    /// A definition model for a log for reading a conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a convo was read up
    /// to a certain message."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogReadConversationDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The message itself.
        public let message: MessageUnion

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
        }

        // Unions
        /// The message itself.
        public enum MessageUnion: ATUnionProtocol {

            /// A message view.
            case messageView(ChatBskyLexicon.Conversation.MessageViewDefinition)

            /// A deleted message view.
            case deletedMessageView(ChatBskyLexicon.Conversation.DeletedMessageViewDefinition)

            /// A system message view.
            case systemMessageView(ChatBskyLexicon.Conversation.SystemMessageViewDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#messageView":
                        self = .messageView(try ChatBskyLexicon.Conversation.MessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#deletedMessageView":
                        self = .deletedMessageView(try ChatBskyLexicon.Conversation.DeletedMessageViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#systemMessageView":
                        self = .systemMessageView(try ChatBskyLexicon.Conversation.SystemMessageViewDefinition(from: decoder))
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
                    case .messageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#messageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .deletedMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#deletedMessageView", forKey: .type)
                        try value.encode(to: encoder)
                    case .systemMessageView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.convo.defs#systemMessageView", forKey: .type)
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

    /// A definition model for a log for adding a member to a group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a member was added to
    /// a group convo. The member who was added gets a logBeginConvo (to create the convo) but also
    /// a logAddMember (to show the system message as the first message the user sees)."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogAddMemberDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataAddMember"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        /// An array of user accounts referred to in the system message.
        public let relatedProfiles: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
            case relatedProfiles
        }
    }

    /// A definition model for a log for removing a member from a group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a member was removed
    /// from a group convo. The member who was removed gets a logLeaveConvo (to leave the convo) but
    /// not a logRemoveMember (because they already left, so can't see the system message)."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogRemoveMemberDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataRemoveMember"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        /// An array of user accounts referred to in the system message.
        public let relatedProfiles: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
            case relatedProfiles
        }
    }

    /// A definition model for a log for a member joining a group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a member joined a
    /// group convo via join link. The member who was added gets a logBeginConvo (to create the
    /// convo) but also a logMemberJoin (to show the system message as the first message the user
    /// sees)."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogMemberJoinDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataMemberJoin"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        /// An array of user accounts referred to in the system message.
        public let relatedProfiles: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
            case relatedProfiles
        }
    }

    /// A definition model for a log for a member leaving a group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a member voluntarily
    /// left a group convo. The member who was removed gets a logLeaveConvo (to leave the convo) but
    /// not a logMemberLeave (because they already left, so can't see the system message)."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogMemberLeaveDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataMemberLeave"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        /// An array of user accounts referred to in the system message.
        public let relatedProfiles: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
            case relatedProfiles
        }
    }

    /// A definition model for a log for locking a group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a group convo was
    /// locked."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogLockConversationDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataLockConvo"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        /// An array of user accounts referred to in the system message.
        public let relatedProfiles: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
            case relatedProfiles
        }
    }

    /// A definition model for a log for unlocking a group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a group convo was
    /// unlocked."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogUnlockConversationDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataUnlockConvo"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        /// An array of user accounts referred to in the system message.
        public let relatedProfiles: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
            case relatedProfiles
        }
    }

    /// A definition model for a log for permanently locking a group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a group convo was
    /// locked permanently."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogLockConversationPermanentlyDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataLockConvoPermanently"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        /// An array of user accounts referred to in the system message.
        public let relatedProfiles: [ChatBskyLexicon.Actor.ProfileViewBasicDefinition]

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
            case relatedProfiles
        }
    }

    /// A definition model for a log for editing a group conversation.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating info about group
    /// convo was edited."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogEditGroupDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataEditGroup"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
        }
    }

    /// A definition model for a log for creating a join link.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a join link was
    /// created for a group convo."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogCreateJoinLinkDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataCreateJoinLink"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
        }
    }

    /// A definition model for a log for editing a join link.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a settings about a
    /// join link for a group convo were edited."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogEditJoinLinkDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataEditJoinLink"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
        }
    }

    /// A definition model for a log for enabling a join link.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a join link was
    /// enabled for a group convo."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogEnableJoinLinkDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataEnableJoinLink"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
        }
    }

    /// A definition model for a log for disabling a join link.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a join link was
    /// disabled for a group convo."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogDisableJoinLinkDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The system message itself.
        ///
        /// - Note: According to the AT Protocol specifications: "A system message with data of type
        /// #systemMessageDataDisableJoinLink"
        public let message: ChatBskyLexicon.Conversation.SystemMessageViewDefinition

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case message
        }
    }

    /// A definition model for a log for an incoming join request.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a join request was
    /// made to a group the viewer owns. Only the owner gets this."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogIncomingJoinRequestDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The user account that requested to join the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Prospective member who requested
        /// to join."
        public let member: ChatBskyLexicon.Actor.ProfileViewBasicDefinition

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case member
        }
    }

    /// A definition model for a log for approving a join request.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a join request was
    /// approved by the viewer. Only the owner gets this. The approved member gets a logBeginConvo."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogApproveJoinRequestDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The user account that requested to join the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Prospective member who requested
        /// to join."
        public let member: ChatBskyLexicon.Actor.ProfileViewBasicDefinition

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case member
        }
    }

    /// A definition model for a log for rejecting a join request.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a join request was
    /// rejected by the viewer. Only the owner gets this."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogRejectJoinRequestDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The user account that requested to join the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Prospective member who requested
        /// to join."
        public let member: ChatBskyLexicon.Actor.ProfileViewBasicDefinition

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case member
        }
    }

    /// A definition model for a log for an outgoing join request.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a join request was
    /// made by the requester. Only requester actor gets this."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogOutgoingJoinRequestDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
        }
    }

    /// A definition model for a log for withdrawing an incoming join request.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating a prospective member
    /// withdrew their join request. Only the owner gets this."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogWithdrawIncomingJoinRequestDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        /// The user account that requested to join the group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Prospective member who withdrew
        /// their join request."
        public let member: ChatBskyLexicon.Actor.ProfileViewBasicDefinition

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
            case member
        }
    }

    /// A definition model for a log for withdrawing an outgoing join request.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating the viewer withdrew
    /// their own join request. Only requester actor gets this."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogWithdrawOutgoingJoinRequestDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
        }
    }

    /// A definition model for a log for reading join requests.
    ///
    /// - Note: According to the AT Protocol specifications: "Event indicating the group owner
    /// marked join requests as read. Only the owner gets this."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/defs.json
    public struct LogReadJoinRequestsDefinition: Sendable, Codable {

        /// The revision of the log.
        public let revision: String

        /// The ID of the conversation.
        public let conversationID: String

        enum CodingKeys: String, CodingKey {
            case revision = "rev"
            case conversationID = "convoId"
        }
    }
}
