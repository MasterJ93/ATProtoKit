//
//  ChatBskyModerationSubscribeModEvents.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Moderation {

    /// The main data model definition for the moderation event stream.
    ///
    /// - Note: According to the AT Protocol specifications: "Subscribe to stream of chat events
    /// targeted to moderation. Private endpoint."
    ///
    /// - Important: This is a moderator task and as such, regular users won't be able to access
    /// this; if they attempt to do so, an error will occur.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
    public struct SubscribeModerationEvents: Sendable, Codable {

        /// A definition model for an event where the first message was sent in a conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Fired when the first message was
        /// sent on a convo."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventConversationFirstMessage: Sendable, Codable {

            /// The ID of the conversation.
            public let conversationID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The ID of the message. Optional.
            public let messageID: String?

            /// An array of decentralized identifiers (DIDs) of the message recipients.
            ///
            /// - Note: According to the AT Protocol specifications: "The list of DIDs message
            /// recipients. Does not include the sender, which is in the `user` field"
            public let recipientDIDs: [String]

            /// The revision of the event.
            public let revision: String

            /// The decentralized identifier (DID) of the author of the message.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the message
            /// author."
            public let authorDID: String

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.conversationID = try container.decode(String.self, forKey: .conversationID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.messageID = try container.decodeIfPresent(String.self, forKey: .messageID)
                self.recipientDIDs = try container.decode([String].self, forKey: .recipientDIDs)
                self.revision = try container.decode(String.self, forKey: .revision)
                self.authorDID = try container.decode(String.self, forKey: .authorDID)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.conversationID, forKey: .conversationID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encodeIfPresent(self.messageID, forKey: .messageID)
                try container.encode(self.recipientDIDs, forKey: .recipientDIDs)
                try container.encode(self.revision, forKey: .revision)
                try container.encode(self.authorDID, forKey: .authorDID)
            }

            enum CodingKeys: String, CodingKey {
                case conversationID = "convoId"
                case createdAt
                case messageID = "messageId"
                case recipientDIDs = "recipients"
                case revision = "rev"
                case authorDID = "user"
            }
        }

        /// A definition model for an event where a group conversation was created.
        ///
        /// - Note: According to the AT Protocol specifications: "Fire when a group chat is
        /// created."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventGroupChatCreated: Sendable, Codable {

            /// The decentralized identifier (DID) of the user account performing the action.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the actor
            /// performing the action. For this event, same as ownerDid."
            public let actorDID: String

            /// The date and time the conversation was created.
            ///
            /// - Note: According to the AT Protocol specifications: "When the group was originally
            /// created."
            public let conversationCreatedAt: Date

            /// The ID of the conversation.
            public let conversationID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The number of members in the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Current member count at the
            /// time of the event."
            public let groupMemberCount: Int

            /// The name of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "The name set at creation
            /// time."
            public let groupName: String

            /// An array of decentralized identifiers (DIDs) of the initial members.
            ///
            /// - Note: According to the AT Protocol specifications: "DIDs of everyone added at
            /// creation time."
            public let initialMemberDIDs: [String]

            /// The decentralized identifier (DID) of the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the group chat
            /// owner."
            public let ownerDID: String

            /// The revision of the event.
            public let revision: String

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.actorDID = try container.decode(String.self, forKey: .actorDID)
                self.conversationCreatedAt = try container.decodeDate(forKey: .conversationCreatedAt)
                self.conversationID = try container.decode(String.self, forKey: .conversationID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.groupMemberCount = try container.decode(Int.self, forKey: .groupMemberCount)
                self.groupName = try container.decode(String.self, forKey: .groupName)
                self.initialMemberDIDs = try container.decode([String].self, forKey: .initialMemberDIDs)
                self.ownerDID = try container.decode(String.self, forKey: .ownerDID)
                self.revision = try container.decode(String.self, forKey: .revision)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.actorDID, forKey: .actorDID)
                try container.encodeDate(self.conversationCreatedAt, forKey: .conversationCreatedAt)
                try container.encode(self.conversationID, forKey: .conversationID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encode(self.groupMemberCount, forKey: .groupMemberCount)
                try container.encode(self.groupName, forKey: .groupName)
                try container.encode(self.initialMemberDIDs, forKey: .initialMemberDIDs)
                try container.encode(self.ownerDID, forKey: .ownerDID)
                try container.encode(self.revision, forKey: .revision)
            }

            enum CodingKeys: String, CodingKey {
                case actorDID = "actorDid"
                case conversationCreatedAt = "convoCreatedAt"
                case conversationID = "convoId"
                case createdAt
                case groupMemberCount
                case groupName
                case initialMemberDIDs = "initialMemberDids"
                case ownerDID = "ownerDid"
                case revision = "rev"
            }
        }

        /// A definition model for an event where a member was added to a group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Fired when a member is added to a
        /// group chat. Note that members are added in the 'request' state."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventGroupChatMemberAdded: Sendable, Codable {

            /// The decentralized identifier (DID) of the user account performing the action.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the actor
            /// performing the action. For this event, same as ownerDid."
            public let actorDID: String

            /// The date and time the conversation was created.
            ///
            /// - Note: According to the AT Protocol specifications: "When the group was originally
            /// created."
            public let conversationCreatedAt: Date

            /// The ID of the conversation.
            public let conversationID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The number of members in the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Current member count at the
            /// time of the event."
            public let groupMemberCount: Int

            /// The name of the group conversation.
            public let groupName: String

            /// The decentralized identifier (DID) of the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the group chat
            /// owner."
            public let ownerDID: String

            /// The number of members who haven't accepted the conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "The number of members who have
            /// not yet accepted the convo."
            public let requestMembersCount: Int

            /// The revision of the event.
            public let revision: String

            /// The decentralized identifier (DID) of the subject member.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the member who was
            /// added."
            public let subjectDID: String

            /// Indicates whether the subject member follows the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Whether the added member
            /// follows the group owner."
            public let doesSubjectFollowOwner: Bool

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.actorDID = try container.decode(String.self, forKey: .actorDID)
                self.conversationCreatedAt = try container.decodeDate(forKey: .conversationCreatedAt)
                self.conversationID = try container.decode(String.self, forKey: .conversationID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.groupMemberCount = try container.decode(Int.self, forKey: .groupMemberCount)
                self.groupName = try container.decode(String.self, forKey: .groupName)
                self.ownerDID = try container.decode(String.self, forKey: .ownerDID)
                self.requestMembersCount = try container.decode(Int.self, forKey: .requestMembersCount)
                self.revision = try container.decode(String.self, forKey: .revision)
                self.subjectDID = try container.decode(String.self, forKey: .subjectDID)
                self.doesSubjectFollowOwner = try container.decode(Bool.self, forKey: .doesSubjectFollowOwner)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.actorDID, forKey: .actorDID)
                try container.encodeDate(self.conversationCreatedAt, forKey: .conversationCreatedAt)
                try container.encode(self.conversationID, forKey: .conversationID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encode(self.groupMemberCount, forKey: .groupMemberCount)
                try container.encode(self.groupName, forKey: .groupName)
                try container.encode(self.ownerDID, forKey: .ownerDID)
                try container.encode(self.requestMembersCount, forKey: .requestMembersCount)
                try container.encode(self.revision, forKey: .revision)
                try container.encode(self.subjectDID, forKey: .subjectDID)
                try container.encode(self.doesSubjectFollowOwner, forKey: .doesSubjectFollowOwner)
            }

            enum CodingKeys: String, CodingKey {
                case actorDID = "actorDid"
                case conversationCreatedAt = "convoCreatedAt"
                case conversationID = "convoId"
                case createdAt
                case groupMemberCount
                case groupName
                case ownerDID = "ownerDid"
                case requestMembersCount
                case revision = "rev"
                case subjectDID = "subjectDid"
                case doesSubjectFollowOwner = "subjectFollowsOwner"
            }
        }

        /// A definition model for an event where a member joined a group conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Fired when a member joins a group
        /// chat via an join link that does not require approval."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventGroupChatMemberJoined: Sendable, Codable {

            /// The decentralized identifier (DID) of the user account performing the action.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the person
            /// joining."
            public let actorDID: String

            /// The date and time the conversation was created.
            ///
            /// - Note: According to the AT Protocol specifications: "When the group was originally
            /// created."
            public let conversationCreatedAt: Date

            /// The ID of the conversation.
            public let conversationID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The number of members in the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Current member count at the
            /// time of the event."
            public let groupMemberCount: Int

            /// The name of the group conversation.
            public let groupName: String

            /// The code of the join link.
            ///
            /// - Note: According to the AT Protocol specifications: "The code of the join link used
            /// to join."
            public let joinLinkCode: String

            /// The decentralized identifier (DID) of the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the group chat
            /// owner."
            public let ownerDID: String

            /// The revision of the event.
            public let revision: String

            /// Indicates whether the subject member follows the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Whether the joining member
            /// follows the group owner."
            public let doesSubjectFollowOwner: Bool

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.actorDID = try container.decode(String.self, forKey: .actorDID)
                self.conversationCreatedAt = try container.decodeDate(forKey: .conversationCreatedAt)
                self.conversationID = try container.decode(String.self, forKey: .conversationID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.groupMemberCount = try container.decode(Int.self, forKey: .groupMemberCount)
                self.groupName = try container.decode(String.self, forKey: .groupName)
                self.joinLinkCode = try container.decode(String.self, forKey: .joinLinkCode)
                self.ownerDID = try container.decode(String.self, forKey: .ownerDID)
                self.revision = try container.decode(String.self, forKey: .revision)
                self.doesSubjectFollowOwner = try container.decode(Bool.self, forKey: .doesSubjectFollowOwner)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.actorDID, forKey: .actorDID)
                try container.encodeDate(self.conversationCreatedAt, forKey: .conversationCreatedAt)
                try container.encode(self.conversationID, forKey: .conversationID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encode(self.groupMemberCount, forKey: .groupMemberCount)
                try container.encode(self.groupName, forKey: .groupName)
                try container.encode(self.joinLinkCode, forKey: .joinLinkCode)
                try container.encode(self.ownerDID, forKey: .ownerDID)
                try container.encode(self.revision, forKey: .revision)
                try container.encode(self.doesSubjectFollowOwner, forKey: .doesSubjectFollowOwner)
            }

            enum CodingKeys: String, CodingKey {
                case actorDID = "actorDid"
                case conversationCreatedAt = "convoCreatedAt"
                case conversationID = "convoId"
                case createdAt
                case groupMemberCount
                case groupName
                case joinLinkCode
                case ownerDID = "ownerDid"
                case revision = "rev"
                case doesSubjectFollowOwner = "subjectFollowsOwner"
            }
        }

        /// A definition model for an event where a user account requested to join a group
        /// conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Fired when a user requests to join
        /// a group chat via an join link that requires approval."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventGroupChatJoinRequest: Sendable, Codable {

            /// The decentralized identifier (DID) of the user account performing the action.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the person
            /// requesting to join."
            public let actorDID: String

            /// The date and time the conversation was created.
            ///
            /// - Note: According to the AT Protocol specifications: "When the group was originally
            /// created."
            public let conversationCreatedAt: Date

            /// The ID of the conversation.
            public let conversationID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The number of members in the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Current member count at the
            /// time of the event."
            public let groupMemberCount: Int

            /// The name of the group conversation.
            public let groupName: String

            /// The code of the join link.
            ///
            /// - Note: According to the AT Protocol specifications: "The code of the join link used
            /// to request joining."
            public let joinLinkCode: String

            /// The decentralized identifier (DID) of the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the group chat
            /// owner."
            public let ownerDID: String

            /// The revision of the event.
            public let revision: String

            /// Indicates whether the subject member follows the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Whether the requesting member
            /// follows the group owner."
            public let doesSubjectFollowOwner: Bool

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.actorDID = try container.decode(String.self, forKey: .actorDID)
                self.conversationCreatedAt = try container.decodeDate(forKey: .conversationCreatedAt)
                self.conversationID = try container.decode(String.self, forKey: .conversationID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.groupMemberCount = try container.decode(Int.self, forKey: .groupMemberCount)
                self.groupName = try container.decode(String.self, forKey: .groupName)
                self.joinLinkCode = try container.decode(String.self, forKey: .joinLinkCode)
                self.ownerDID = try container.decode(String.self, forKey: .ownerDID)
                self.revision = try container.decode(String.self, forKey: .revision)
                self.doesSubjectFollowOwner = try container.decode(Bool.self, forKey: .doesSubjectFollowOwner)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.actorDID, forKey: .actorDID)
                try container.encodeDate(self.conversationCreatedAt, forKey: .conversationCreatedAt)
                try container.encode(self.conversationID, forKey: .conversationID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encode(self.groupMemberCount, forKey: .groupMemberCount)
                try container.encode(self.groupName, forKey: .groupName)
                try container.encode(self.joinLinkCode, forKey: .joinLinkCode)
                try container.encode(self.ownerDID, forKey: .ownerDID)
                try container.encode(self.revision, forKey: .revision)
                try container.encode(self.doesSubjectFollowOwner, forKey: .doesSubjectFollowOwner)
            }

            enum CodingKeys: String, CodingKey {
                case actorDID = "actorDid"
                case conversationCreatedAt = "convoCreatedAt"
                case conversationID = "convoId"
                case createdAt
                case groupMemberCount
                case groupName
                case joinLinkCode
                case ownerDID = "ownerDid"
                case revision = "rev"
                case doesSubjectFollowOwner = "subjectFollowsOwner"
            }
        }

        /// A definition model for an event where a join request was approved.
        ///
        /// - Note: According to the AT Protocol specifications: "Fired when a join request is
        /// approved by the group owner."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventGroupChatJoinRequestApproved: Sendable, Codable {

            /// The decentralized identifier (DID) of the user account performing the action.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the owner approving
            /// the request."
            public let actorDID: String

            /// The date and time the conversation was created.
            ///
            /// - Note: According to the AT Protocol specifications: "When the group was originally
            /// created."
            public let conversationCreatedAt: Date

            /// The ID of the conversation.
            public let conversationID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The number of members in the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Current member count at the
            /// time of the event."
            public let groupMemberCount: Int

            /// The name of the group conversation.
            public let groupName: String

            /// The decentralized identifier (DID) of the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the group chat
            /// owner."
            public let ownerDID: String

            /// The revision of the event.
            public let revision: String

            /// The decentralized identifier (DID) of the subject member.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the member whose
            /// request was approved."
            public let subjectDID: String

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.actorDID = try container.decode(String.self, forKey: .actorDID)
                self.conversationCreatedAt = try container.decodeDate(forKey: .conversationCreatedAt)
                self.conversationID = try container.decode(String.self, forKey: .conversationID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.groupMemberCount = try container.decode(Int.self, forKey: .groupMemberCount)
                self.groupName = try container.decode(String.self, forKey: .groupName)
                self.ownerDID = try container.decode(String.self, forKey: .ownerDID)
                self.revision = try container.decode(String.self, forKey: .revision)
                self.subjectDID = try container.decode(String.self, forKey: .subjectDID)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.actorDID, forKey: .actorDID)
                try container.encodeDate(self.conversationCreatedAt, forKey: .conversationCreatedAt)
                try container.encode(self.conversationID, forKey: .conversationID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encode(self.groupMemberCount, forKey: .groupMemberCount)
                try container.encode(self.groupName, forKey: .groupName)
                try container.encode(self.ownerDID, forKey: .ownerDID)
                try container.encode(self.revision, forKey: .revision)
                try container.encode(self.subjectDID, forKey: .subjectDID)
            }

            enum CodingKeys: String, CodingKey {
                case actorDID = "actorDid"
                case conversationCreatedAt = "convoCreatedAt"
                case conversationID = "convoId"
                case createdAt
                case groupMemberCount
                case groupName
                case ownerDID = "ownerDid"
                case revision = "rev"
                case subjectDID = "subjectDid"
            }
        }

        /// A definition model for an event where a join request was rejected.
        ///
        /// - Note: According to the AT Protocol specifications: "Fired when a join request is
        /// rejected by the group owner."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventGroupChatJoinRequestRejected: Sendable, Codable {

            /// The decentralized identifier (DID) of the user account performing the action.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the owner rejecting
            /// the request."
            public let actorDID: String

            /// The date and time the conversation was created.
            ///
            /// - Note: According to the AT Protocol specifications: "When the group was originally
            /// created."
            public let conversationCreatedAt: Date

            /// The ID of the conversation.
            public let conversationID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The number of members in the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Current member count at the
            /// time of the event."
            public let groupMemberCount: Int

            /// The name of the group conversation.
            public let groupName: String

            /// The decentralized identifier (DID) of the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the group chat
            /// owner."
            public let ownerDID: String

            /// The revision of the event.
            public let revision: String

            /// The decentralized identifier (DID) of the subject member.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the member whose
            /// request was rejected."
            public let subjectDID: String

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.actorDID = try container.decode(String.self, forKey: .actorDID)
                self.conversationCreatedAt = try container.decodeDate(forKey: .conversationCreatedAt)
                self.conversationID = try container.decode(String.self, forKey: .conversationID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.groupMemberCount = try container.decode(Int.self, forKey: .groupMemberCount)
                self.groupName = try container.decode(String.self, forKey: .groupName)
                self.ownerDID = try container.decode(String.self, forKey: .ownerDID)
                self.revision = try container.decode(String.self, forKey: .revision)
                self.subjectDID = try container.decode(String.self, forKey: .subjectDID)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.actorDID, forKey: .actorDID)
                try container.encodeDate(self.conversationCreatedAt, forKey: .conversationCreatedAt)
                try container.encode(self.conversationID, forKey: .conversationID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encode(self.groupMemberCount, forKey: .groupMemberCount)
                try container.encode(self.groupName, forKey: .groupName)
                try container.encode(self.ownerDID, forKey: .ownerDID)
                try container.encode(self.revision, forKey: .revision)
                try container.encode(self.subjectDID, forKey: .subjectDID)
            }

            enum CodingKeys: String, CodingKey {
                case actorDID = "actorDid"
                case conversationCreatedAt = "convoCreatedAt"
                case conversationID = "convoId"
                case createdAt
                case groupMemberCount
                case groupName
                case ownerDID = "ownerDid"
                case revision = "rev"
                case subjectDID = "subjectDid"
            }
        }

        /// A definition model for an event where a conversation was accepted.
        ///
        /// - Note: According to the AT Protocol specifications: "Fired when a user accepts a chat
        /// convo, either explicitly or by sending a message."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventChatAccepted: Sendable, Codable {

            /// The decentralized identifier (DID) of the user account performing the action.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the person
            /// accepting the convo."
            public let actorDID: String

            /// The date and time the conversation was created.
            ///
            /// - Note: According to the AT Protocol specifications: "When the convo was originally
            /// created."
            public let conversationCreatedAt: Date

            /// The ID of the conversation.
            public let conversationID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The number of members in the group conversation. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Current member count at the
            /// time of the event. Only present for group convos."
            public let groupMemberCount: Int?

            /// The name of the group conversation. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "The name of the group chat.
            /// Only present for group convos."
            public let groupName: String?

            /// The method used to accept the conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "How the convo was accepted."
            public let method: Method

            /// The decentralized identifier (DID) of the owner of the group conversation. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the group chat
            /// owner. Only present for group convos."
            public let ownerDID: String?

            /// The revision of the event.
            public let revision: String

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.actorDID = try container.decode(String.self, forKey: .actorDID)
                self.conversationCreatedAt = try container.decodeDate(forKey: .conversationCreatedAt)
                self.conversationID = try container.decode(String.self, forKey: .conversationID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.groupMemberCount = try container.decodeIfPresent(Int.self, forKey: .groupMemberCount)
                self.groupName = try container.decodeIfPresent(String.self, forKey: .groupName)
                self.method = try container.decode(Method.self, forKey: .method)
                self.ownerDID = try container.decodeIfPresent(String.self, forKey: .ownerDID)
                self.revision = try container.decode(String.self, forKey: .revision)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.actorDID, forKey: .actorDID)
                try container.encodeDate(self.conversationCreatedAt, forKey: .conversationCreatedAt)
                try container.encode(self.conversationID, forKey: .conversationID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encodeIfPresent(self.groupMemberCount, forKey: .groupMemberCount)
                try container.encodeIfPresent(self.groupName, forKey: .groupName)
                try container.encode(self.method, forKey: .method)
                try container.encodeIfPresent(self.ownerDID, forKey: .ownerDID)
                try container.encode(self.revision, forKey: .revision)
            }

            enum CodingKeys: String, CodingKey {
                case actorDID = "actorDid"
                case conversationCreatedAt = "convoCreatedAt"
                case conversationID = "convoId"
                case createdAt
                case groupMemberCount
                case groupName
                case method
                case ownerDID = "ownerDid"
                case revision = "rev"
            }

            // Enums
            /// The method used to accept the conversation.
            public enum Method: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

                /// The `explicit` value.
                case explicit

                /// The `message` value.
                case message

                /// An unknown value that the object may contain.
                case unknown(String)

                public var rawValue: String {
                    switch self {
                        case .explicit:
                            return "explicit"
                        case .message:
                            return "message"
                        case .unknown(let value):
                            return value
                    }
                }

                public init(rawValue: String) {
                    switch rawValue {
                        case "explicit":
                            self = .explicit
                        case "message":
                            self = .message
                        default:
                            self = .unknown(rawValue)
                    }
                }
            }
        }

        /// A definition model for an event where a member left or was removed from a group
        /// conversation.
        ///
        /// - Note: According to the AT Protocol specifications: "Fired when a member leaves or is
        /// removed from a group chat."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventGroupChatMemberLeft: Sendable, Codable {

            /// The decentralized identifier (DID) of the user account performing the action.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the actor. For
            /// voluntary: the person leaving. For kicked: the owner."
            public let actorDID: String

            /// The date and time the conversation was created.
            ///
            /// - Note: According to the AT Protocol specifications: "When the group was originally
            /// created."
            public let conversationCreatedAt: Date

            /// The ID of the conversation.
            public let conversationID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The number of members in the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Current member count at the
            /// time of the event."
            public let groupMemberCount: Int

            /// The name of the group conversation.
            public let groupName: String

            /// The method used to leave the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "How the member left."
            public let leaveMethod: LeaveMethod

            /// The decentralized identifier (DID) of the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the group chat
            /// owner."
            public let ownerDID: String

            /// The revision of the event.
            public let revision: String

            /// The decentralized identifier (DID) of the subject member.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the member who left
            /// or was removed."
            public let subjectDID: String

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.actorDID = try container.decode(String.self, forKey: .actorDID)
                self.conversationCreatedAt = try container.decodeDate(forKey: .conversationCreatedAt)
                self.conversationID = try container.decode(String.self, forKey: .conversationID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.groupMemberCount = try container.decode(Int.self, forKey: .groupMemberCount)
                self.groupName = try container.decode(String.self, forKey: .groupName)
                self.leaveMethod = try container.decode(LeaveMethod.self, forKey: .leaveMethod)
                self.ownerDID = try container.decode(String.self, forKey: .ownerDID)
                self.revision = try container.decode(String.self, forKey: .revision)
                self.subjectDID = try container.decode(String.self, forKey: .subjectDID)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.actorDID, forKey: .actorDID)
                try container.encodeDate(self.conversationCreatedAt, forKey: .conversationCreatedAt)
                try container.encode(self.conversationID, forKey: .conversationID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encode(self.groupMemberCount, forKey: .groupMemberCount)
                try container.encode(self.groupName, forKey: .groupName)
                try container.encode(self.leaveMethod, forKey: .leaveMethod)
                try container.encode(self.ownerDID, forKey: .ownerDID)
                try container.encode(self.revision, forKey: .revision)
                try container.encode(self.subjectDID, forKey: .subjectDID)
            }

            enum CodingKeys: String, CodingKey {
                case actorDID = "actorDid"
                case conversationCreatedAt = "convoCreatedAt"
                case conversationID = "convoId"
                case createdAt
                case groupMemberCount
                case groupName
                case leaveMethod
                case ownerDID = "ownerDid"
                case revision = "rev"
                case subjectDID = "subjectDid"
            }

            // Enums
            /// The method used to leave the group conversation.
            public enum LeaveMethod: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

                /// The `voluntary` value.
                case voluntary

                /// The `kicked` value.
                case kicked

                /// An unknown value that the object may contain.
                case unknown(String)

                public var rawValue: String {
                    switch self {
                        case .voluntary:
                            return "voluntary"
                        case .kicked:
                            return "kicked"
                        case .unknown(let value):
                            return value
                    }
                }

                public init(rawValue: String) {
                    switch rawValue {
                        case "voluntary":
                            self = .voluntary
                        case "kicked":
                            self = .kicked
                        default:
                            self = .unknown(rawValue)
                    }
                }
            }
        }

        /// A definition model for an event where a group conversation was updated.
        ///
        /// - Note: According to the AT Protocol specifications: "Fired when a group chat's metadata
        /// or status changes."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventGroupChatUpdated: Sendable, Codable {

            /// The decentralized identifier (DID) of the user account performing the action.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the actor
            /// performing the action (the owner)."
            public let actorDID: String

            /// The date and time the conversation was created.
            ///
            /// - Note: According to the AT Protocol specifications: "When the group was originally
            /// created."
            public let conversationCreatedAt: Date

            /// The ID of the conversation.
            public let conversationID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The number of members in the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Current member count at the
            /// time of the event."
            public let groupMemberCount: Int

            /// The name of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "Current group name."
            public let groupName: String

            /// The code of the join link. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "The code of the join link.
            /// Only present when updateType is join-link-related."
            public let joinLinkCode: String?

            /// Indicates whether the join link is restricted to followers of the owner. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Whether the join link is
            /// restricted to followers of the owner. Only present when updateType is
            /// join-link-related."
            public let isJoinLinkFollowersOnly: Bool?

            /// Indicates whether the join link requires approval from the owner. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Whether the join link requires
            /// owner approval to join. Only present when updateType is join-link-related."
            public let isJoinLinkApprovalRequired: Bool?

            /// The reason the group conversation was locked. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Why the group was locked. Only
            /// present when updateType is 'locked'."
            public let lockReason: LockReason?

            /// The new name of the group conversation. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "The new group name. Only
            /// present when updateType is 'name_changed'."
            public let newName: String?

            /// The previous name of the group conversation. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "The previous group name. Only
            /// present when updateType is 'name_changed'."
            public let oldName: String?

            /// The decentralized identifier (DID) of the owner of the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the group chat
            /// owner."
            public let ownerDID: String

            /// The revision of the event.
            public let revision: String

            /// The type of update made to the group conversation.
            ///
            /// - Note: According to the AT Protocol specifications: "What changed."
            public let updateType: UpdateType

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.actorDID = try container.decode(String.self, forKey: .actorDID)
                self.conversationCreatedAt = try container.decodeDate(forKey: .conversationCreatedAt)
                self.conversationID = try container.decode(String.self, forKey: .conversationID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.groupMemberCount = try container.decode(Int.self, forKey: .groupMemberCount)
                self.groupName = try container.decode(String.self, forKey: .groupName)
                self.joinLinkCode = try container.decodeIfPresent(String.self, forKey: .joinLinkCode)
                self.isJoinLinkFollowersOnly = try container.decodeIfPresent(Bool.self, forKey: .isJoinLinkFollowersOnly)
                self.isJoinLinkApprovalRequired = try container.decodeIfPresent(Bool.self, forKey: .isJoinLinkApprovalRequired)
                self.lockReason = try container.decodeIfPresent(LockReason.self, forKey: .lockReason)
                self.newName = try container.decodeIfPresent(String.self, forKey: .newName)
                self.oldName = try container.decodeIfPresent(String.self, forKey: .oldName)
                self.ownerDID = try container.decode(String.self, forKey: .ownerDID)
                self.revision = try container.decode(String.self, forKey: .revision)
                self.updateType = try container.decode(UpdateType.self, forKey: .updateType)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.actorDID, forKey: .actorDID)
                try container.encodeDate(self.conversationCreatedAt, forKey: .conversationCreatedAt)
                try container.encode(self.conversationID, forKey: .conversationID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encode(self.groupMemberCount, forKey: .groupMemberCount)
                try container.encode(self.groupName, forKey: .groupName)
                try container.encodeIfPresent(self.joinLinkCode, forKey: .joinLinkCode)
                try container.encodeIfPresent(self.isJoinLinkFollowersOnly, forKey: .isJoinLinkFollowersOnly)
                try container.encodeIfPresent(self.isJoinLinkApprovalRequired, forKey: .isJoinLinkApprovalRequired)
                try container.encodeIfPresent(self.lockReason, forKey: .lockReason)
                try container.encodeIfPresent(self.newName, forKey: .newName)
                try container.encodeIfPresent(self.oldName, forKey: .oldName)
                try container.encode(self.ownerDID, forKey: .ownerDID)
                try container.encode(self.revision, forKey: .revision)
                try container.encode(self.updateType, forKey: .updateType)
            }

            enum CodingKeys: String, CodingKey {
                case actorDID = "actorDid"
                case conversationCreatedAt = "convoCreatedAt"
                case conversationID = "convoId"
                case createdAt
                case groupMemberCount
                case groupName
                case joinLinkCode
                case isJoinLinkFollowersOnly = "joinLinkFollowersOnly"
                case isJoinLinkApprovalRequired = "joinLinkRequiresApproval"
                case lockReason
                case newName
                case oldName
                case ownerDID = "ownerDid"
                case revision = "rev"
                case updateType
            }

            // Enums
            /// The reason the group conversation was locked.
            public enum LockReason: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

                /// The `owner_action` value.
                case ownerAction

                /// The `owner_left` value.
                case ownerLeft

                /// The `owner_deactivated` value.
                case ownerDeactivated

                /// The `owner_deleted` value.
                case ownerDeleted

                /// The `owner_suspended` value.
                case ownerSuspended

                /// The `owner_taken_down` value.
                case ownerTakenDown

                /// The `label_applied` value.
                case labelApplied

                /// The `convo_taken_down` value.
                case convoTakenDown

                /// An unknown value that the object may contain.
                case unknown(String)

                public var rawValue: String {
                    switch self {
                        case .ownerAction:
                            return "owner_action"
                        case .ownerLeft:
                            return "owner_left"
                        case .ownerDeactivated:
                            return "owner_deactivated"
                        case .ownerDeleted:
                            return "owner_deleted"
                        case .ownerSuspended:
                            return "owner_suspended"
                        case .ownerTakenDown:
                            return "owner_taken_down"
                        case .labelApplied:
                            return "label_applied"
                        case .convoTakenDown:
                            return "convo_taken_down"
                        case .unknown(let value):
                            return value
                    }
                }

                public init(rawValue: String) {
                    switch rawValue {
                        case "owner_action":
                            self = .ownerAction
                        case "owner_left":
                            self = .ownerLeft
                        case "owner_deactivated":
                            self = .ownerDeactivated
                        case "owner_deleted":
                            self = .ownerDeleted
                        case "owner_suspended":
                            self = .ownerSuspended
                        case "owner_taken_down":
                            self = .ownerTakenDown
                        case "label_applied":
                            self = .labelApplied
                        case "convo_taken_down":
                            self = .convoTakenDown
                        default:
                            self = .unknown(rawValue)
                    }
                }
            }

            /// The type of update made to the group conversation.
            public enum UpdateType: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

                /// The `name_changed` value.
                case nameChanged

                /// The `locked` value.
                case locked

                /// The `locked_permanently` value.
                case lockedPermanently

                /// The `unlocked` value.
                case unlocked

                /// The `join_link_created` value.
                case joinLinkCreated

                /// The `join_link_disabled` value.
                case joinLinkDisabled

                /// The `join_link_settings_changed` value.
                case joinLinkSettingsChanged

                /// An unknown value that the object may contain.
                case unknown(String)

                public var rawValue: String {
                    switch self {
                        case .nameChanged:
                            return "name_changed"
                        case .locked:
                            return "locked"
                        case .lockedPermanently:
                            return "locked_permanently"
                        case .unlocked:
                            return "unlocked"
                        case .joinLinkCreated:
                            return "join_link_created"
                        case .joinLinkDisabled:
                            return "join_link_disabled"
                        case .joinLinkSettingsChanged:
                            return "join_link_settings_changed"
                        case .unknown(let value):
                            return value
                    }
                }

                public init(rawValue: String) {
                    switch rawValue {
                        case "name_changed":
                            self = .nameChanged
                        case "locked":
                            self = .locked
                        case "locked_permanently":
                            self = .lockedPermanently
                        case "unlocked":
                            self = .unlocked
                        case "join_link_created":
                            self = .joinLinkCreated
                        case "join_link_disabled":
                            self = .joinLinkDisabled
                        case "join_link_settings_changed":
                            self = .joinLinkSettingsChanged
                        default:
                            self = .unknown(rawValue)
                    }
                }
            }
        }

        /// A definition model for an event where a user account exceeded a rate limit.
        ///
        /// - Note: According to the AT Protocol specifications: "Fired when a user exceeds a rate
        /// limit."
        ///
        /// - SeeAlso: This is based on the [`chat.bsky.moderation.subscribeModEvents`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/subscribeModEvents.json
        public struct EventRateLimitExceeded: Sendable, Codable {

            /// The decentralized identifier (DID) of the user account performing the action.
            ///
            /// - Note: According to the AT Protocol specifications: "The DID of the user who hit
            /// the rate limit."
            public let actorDID: String

            /// The date and time the event was created.
            public let createdAt: Date

            /// The endpoint that was rate limited.
            ///
            /// - Note: According to the AT Protocol specifications: "The NSID of the endpoint that
            /// was rate limited."
            public let endpoint: String

            /// The revision of the event.
            public let revision: String

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.actorDID = try container.decode(String.self, forKey: .actorDID)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.endpoint = try container.decode(String.self, forKey: .endpoint)
                self.revision = try container.decode(String.self, forKey: .revision)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.actorDID, forKey: .actorDID)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encode(self.endpoint, forKey: .endpoint)
                try container.encode(self.revision, forKey: .revision)
            }

            enum CodingKeys: String, CodingKey {
                case actorDID = "actorDid"
                case createdAt
                case endpoint
                case revision = "rev"
            }
        }

        // Unions
        /// A reference containing the list of moderation events.
        public enum MessageUnion: ATUnionProtocol {

            /// An event where the first message was sent in a conversation.
            case eventConversationFirstMessage(EventConversationFirstMessage)

            /// An event where a group conversation was created.
            case eventGroupChatCreated(EventGroupChatCreated)

            /// An event where a member was added to a group conversation.
            case eventGroupChatMemberAdded(EventGroupChatMemberAdded)

            /// An event where a member joined a group conversation.
            case eventGroupChatMemberJoined(EventGroupChatMemberJoined)

            /// An event where a user account requested to join a group conversation.
            case eventGroupChatJoinRequest(EventGroupChatJoinRequest)

            /// An event where a join request was approved.
            case eventGroupChatJoinRequestApproved(EventGroupChatJoinRequestApproved)

            /// An event where a join request was rejected.
            case eventGroupChatJoinRequestRejected(EventGroupChatJoinRequestRejected)

            /// An event where a conversation was accepted.
            case eventChatAccepted(EventChatAccepted)

            /// An event where a member left or was removed from a group conversation.
            case eventGroupChatMemberLeft(EventGroupChatMemberLeft)

            /// An event where a group conversation was updated.
            case eventGroupChatUpdated(EventGroupChatUpdated)

            /// An event where a user account exceeded a rate limit.
            case eventRateLimitExceeded(EventRateLimitExceeded)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.moderation.subscribeModEvents#eventConvoFirstMessage":
                        self = .eventConversationFirstMessage(try EventConversationFirstMessage(from: decoder))
                    case "chat.bsky.moderation.subscribeModEvents#eventGroupChatCreated":
                        self = .eventGroupChatCreated(try EventGroupChatCreated(from: decoder))
                    case "chat.bsky.moderation.subscribeModEvents#eventGroupChatMemberAdded":
                        self = .eventGroupChatMemberAdded(try EventGroupChatMemberAdded(from: decoder))
                    case "chat.bsky.moderation.subscribeModEvents#eventGroupChatMemberJoined":
                        self = .eventGroupChatMemberJoined(try EventGroupChatMemberJoined(from: decoder))
                    case "chat.bsky.moderation.subscribeModEvents#eventGroupChatJoinRequest":
                        self = .eventGroupChatJoinRequest(try EventGroupChatJoinRequest(from: decoder))
                    case "chat.bsky.moderation.subscribeModEvents#eventGroupChatJoinRequestApproved":
                        self = .eventGroupChatJoinRequestApproved(try EventGroupChatJoinRequestApproved(from: decoder))
                    case "chat.bsky.moderation.subscribeModEvents#eventGroupChatJoinRequestRejected":
                        self = .eventGroupChatJoinRequestRejected(try EventGroupChatJoinRequestRejected(from: decoder))
                    case "chat.bsky.moderation.subscribeModEvents#eventChatAccepted":
                        self = .eventChatAccepted(try EventChatAccepted(from: decoder))
                    case "chat.bsky.moderation.subscribeModEvents#eventGroupChatMemberLeft":
                        self = .eventGroupChatMemberLeft(try EventGroupChatMemberLeft(from: decoder))
                    case "chat.bsky.moderation.subscribeModEvents#eventGroupChatUpdated":
                        self = .eventGroupChatUpdated(try EventGroupChatUpdated(from: decoder))
                    case "chat.bsky.moderation.subscribeModEvents#eventRateLimitExceeded":
                        self = .eventRateLimitExceeded(try EventRateLimitExceeded(from: decoder))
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
                    case .eventConversationFirstMessage(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventConvoFirstMessage", forKey: .type)
                        try value.encode(to: encoder)
                    case .eventGroupChatCreated(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventGroupChatCreated", forKey: .type)
                        try value.encode(to: encoder)
                    case .eventGroupChatMemberAdded(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventGroupChatMemberAdded", forKey: .type)
                        try value.encode(to: encoder)
                    case .eventGroupChatMemberJoined(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventGroupChatMemberJoined", forKey: .type)
                        try value.encode(to: encoder)
                    case .eventGroupChatJoinRequest(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventGroupChatJoinRequest", forKey: .type)
                        try value.encode(to: encoder)
                    case .eventGroupChatJoinRequestApproved(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventGroupChatJoinRequestApproved", forKey: .type)
                        try value.encode(to: encoder)
                    case .eventGroupChatJoinRequestRejected(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventGroupChatJoinRequestRejected", forKey: .type)
                        try value.encode(to: encoder)
                    case .eventChatAccepted(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventChatAccepted", forKey: .type)
                        try value.encode(to: encoder)
                    case .eventGroupChatMemberLeft(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventGroupChatMemberLeft", forKey: .type)
                        try value.encode(to: encoder)
                    case .eventGroupChatUpdated(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventGroupChatUpdated", forKey: .type)
                        try value.encode(to: encoder)
                    case .eventRateLimitExceeded(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("chat.bsky.moderation.subscribeModEvents#eventRateLimitExceeded", forKey: .type)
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
}
