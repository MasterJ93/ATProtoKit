//
//  ChatBskyConvoGetLog.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-19.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Conversation {

    /// An output model for getting logs for messages.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.getLog`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/chat/bsky/convo/getLog.json
    public struct GetLogOutput: ATUnionProtocol {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of logs.
        public let logs: [LogsUnion]

        // Unions
        /// A reference containing the list of message logs.
        public enum LogsUnion: ATUnionProtocol {

            /// A log entry for beginning the coversation.
            case beginConversation(ChatBskyLexicon.Conversation.LogBeginConversationDefinition)

            /// A log entry for accepting a conversation.
            case acceptConversation(ChatBskyLexicon.Conversation.LogAcceptConversationDefinition)

            /// A log entry for leaving the conversation.
            case leaveConversation(ChatBskyLexicon.Conversation.LogLeaveConversationDefinition)

            /// A log entry for muting a conversation.
            case muteConversation(ChatBskyLexicon.Conversation.LogMuteConversationDefinition)

            /// A log entry for unmute a conversation.
            case unmuteConversation(ChatBskyLexicon.Conversation.LogUnmuteConversationDefinition)

            /// A log entry for creating a message.
            case createMessage(ChatBskyLexicon.Conversation.LogCreateMessageDefinition)

            /// A log entry for deleting a message.
            case deleteMessage(ChatBskyLexicon.Conversation.LogDeleteMessageDefinition)

            /// A log entry for reading a message.
            case readMessage(ChatBskyLexicon.Conversation.LogReadMessageDefinition)

            /// A log entry for adding a reaction.
            case addReaction(ChatBskyLexicon.Conversation.LogAddReactionViewDefinition)

            /// A log entry for removing a reaction.
            case removeReaction(ChatBskyLexicon.Conversation.LogRemoveReactionDefinition)

            /// A log entry for reading a conversation.
            case readConversation(ChatBskyLexicon.Conversation.LogReadConversationDefinition)

            /// A log entry for adding a member to a group conversation.
            case addMember(ChatBskyLexicon.Conversation.LogAddMemberDefinition)

            /// A log entry for removing a member from a group conversation.
            case removeMember(ChatBskyLexicon.Conversation.LogRemoveMemberDefinition)

            /// A log entry for a member joining a group conversation.
            case memberJoin(ChatBskyLexicon.Conversation.LogMemberJoinDefinition)

            /// A log entry for a member leaving a group conversation.
            case memberLeave(ChatBskyLexicon.Conversation.LogMemberLeaveDefinition)

            /// A log entry for locking a group conversation.
            case lockConversation(ChatBskyLexicon.Conversation.LogLockConversationDefinition)

            /// A log entry for unlocking a group conversation.
            case unlockConversation(ChatBskyLexicon.Conversation.LogUnlockConversationDefinition)

            /// A log entry for permanently locking a group conversation.
            case lockConversationPermanently(ChatBskyLexicon.Conversation.LogLockConversationPermanentlyDefinition)

            /// A log entry for editing a group conversation.
            case editGroup(ChatBskyLexicon.Conversation.LogEditGroupDefinition)

            /// A log entry for creating a join link.
            case createJoinLink(ChatBskyLexicon.Conversation.LogCreateJoinLinkDefinition)

            /// A log entry for editing a join link.
            case editJoinLink(ChatBskyLexicon.Conversation.LogEditJoinLinkDefinition)

            /// A log entry for enabling a join link.
            case enableJoinLink(ChatBskyLexicon.Conversation.LogEnableJoinLinkDefinition)

            /// A log entry for disabling a join link.
            case disableJoinLink(ChatBskyLexicon.Conversation.LogDisableJoinLinkDefinition)

            /// A log entry for an incoming join request.
            case incomingJoinRequest(ChatBskyLexicon.Conversation.LogIncomingJoinRequestDefinition)

            /// A log entry for approving a join request.
            case approveJoinRequest(ChatBskyLexicon.Conversation.LogApproveJoinRequestDefinition)

            /// A log entry for rejecting a join request.
            case rejectJoinRequest(ChatBskyLexicon.Conversation.LogRejectJoinRequestDefinition)

            /// A log entry for an outgoing join request.
            case outgoingJoinRequest(ChatBskyLexicon.Conversation.LogOutgoingJoinRequestDefinition)

            /// A log entry for withdrawing an incoming join request.
            case withdrawIncomingJoinRequest(ChatBskyLexicon.Conversation.LogWithdrawIncomingJoinRequestDefinition)

            /// A log entry for withdrawing an outgoing join request.
            case withdrawOutgoingJoinRequest(ChatBskyLexicon.Conversation.LogWithdrawOutgoingJoinRequestDefinition)

            /// A log entry for reading join requests.
            case readJoinRequests(ChatBskyLexicon.Conversation.LogReadJoinRequestsDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "chat.bsky.convo.defs#logBeginConvo":
                        self = .beginConversation(try ChatBskyLexicon.Conversation.LogBeginConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logAcceptConvo":
                        self = .acceptConversation(try ChatBskyLexicon.Conversation.LogAcceptConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logLeaveConvo":
                        self = .leaveConversation(try ChatBskyLexicon.Conversation.LogLeaveConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logMuteConvo":
                        self = .muteConversation(try ChatBskyLexicon.Conversation.LogMuteConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logUnmuteConvo":
                        self = .unmuteConversation(try ChatBskyLexicon.Conversation.LogUnmuteConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logCreateMessage":
                        self = .createMessage(try ChatBskyLexicon.Conversation.LogCreateMessageDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logDeleteMessage":
                        self = .deleteMessage(try ChatBskyLexicon.Conversation.LogDeleteMessageDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logReadMessage":
                        self = .readMessage(try ChatBskyLexicon.Conversation.LogReadMessageDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logAddReaction":
                        self = .addReaction(try ChatBskyLexicon.Conversation.LogAddReactionViewDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logRemoveReaction":
                        self = .removeReaction(try ChatBskyLexicon.Conversation.LogRemoveReactionDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logReadConvo":
                        self = .readConversation(try ChatBskyLexicon.Conversation.LogReadConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logAddMember":
                        self = .addMember(try ChatBskyLexicon.Conversation.LogAddMemberDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logRemoveMember":
                        self = .removeMember(try ChatBskyLexicon.Conversation.LogRemoveMemberDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logMemberJoin":
                        self = .memberJoin(try ChatBskyLexicon.Conversation.LogMemberJoinDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logMemberLeave":
                        self = .memberLeave(try ChatBskyLexicon.Conversation.LogMemberLeaveDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logLockConvo":
                        self = .lockConversation(try ChatBskyLexicon.Conversation.LogLockConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logUnlockConvo":
                        self = .unlockConversation(try ChatBskyLexicon.Conversation.LogUnlockConversationDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logLockConvoPermanently":
                        self = .lockConversationPermanently(try ChatBskyLexicon.Conversation.LogLockConversationPermanentlyDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logEditGroup":
                        self = .editGroup(try ChatBskyLexicon.Conversation.LogEditGroupDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logCreateJoinLink":
                        self = .createJoinLink(try ChatBskyLexicon.Conversation.LogCreateJoinLinkDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logEditJoinLink":
                        self = .editJoinLink(try ChatBskyLexicon.Conversation.LogEditJoinLinkDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logEnableJoinLink":
                        self = .enableJoinLink(try ChatBskyLexicon.Conversation.LogEnableJoinLinkDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logDisableJoinLink":
                        self = .disableJoinLink(try ChatBskyLexicon.Conversation.LogDisableJoinLinkDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logIncomingJoinRequest":
                        self = .incomingJoinRequest(try ChatBskyLexicon.Conversation.LogIncomingJoinRequestDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logApproveJoinRequest":
                        self = .approveJoinRequest(try ChatBskyLexicon.Conversation.LogApproveJoinRequestDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logRejectJoinRequest":
                        self = .rejectJoinRequest(try ChatBskyLexicon.Conversation.LogRejectJoinRequestDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logOutgoingJoinRequest":
                        self = .outgoingJoinRequest(try ChatBskyLexicon.Conversation.LogOutgoingJoinRequestDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logWithdrawIncomingJoinRequest":
                        self = .withdrawIncomingJoinRequest(try ChatBskyLexicon.Conversation.LogWithdrawIncomingJoinRequestDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logWithdrawOutgoingJoinRequest":
                        self = .withdrawOutgoingJoinRequest(try ChatBskyLexicon.Conversation.LogWithdrawOutgoingJoinRequestDefinition(from: decoder))
                    case "chat.bsky.convo.defs#logReadJoinRequests":
                        self = .readJoinRequests(try ChatBskyLexicon.Conversation.LogReadJoinRequestsDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()

                switch self {
                    case .beginConversation(let value):
                        try container.encode(value)
                    case .acceptConversation(let value):
                        try container.encode(value)
                    case .leaveConversation(let value):
                        try container.encode(value)
                    case .muteConversation(let value):
                        try container.encode(value)
                    case .unmuteConversation(let value):
                        try container.encode(value)
                    case .createMessage(let value):
                        try container.encode(value)
                    case .deleteMessage(let value):
                        try container.encode(value)
                    case .readMessage(let value):
                        try container.encode(value)
                    case .addReaction(let value):
                        try container.encode(value)
                    case .removeReaction(let value):
                        try container.encode(value)
                    case .readConversation(let value):
                        try container.encode(value)
                    case .addMember(let value):
                        try container.encode(value)
                    case .removeMember(let value):
                        try container.encode(value)
                    case .memberJoin(let value):
                        try container.encode(value)
                    case .memberLeave(let value):
                        try container.encode(value)
                    case .lockConversation(let value):
                        try container.encode(value)
                    case .unlockConversation(let value):
                        try container.encode(value)
                    case .lockConversationPermanently(let value):
                        try container.encode(value)
                    case .editGroup(let value):
                        try container.encode(value)
                    case .createJoinLink(let value):
                        try container.encode(value)
                    case .editJoinLink(let value):
                        try container.encode(value)
                    case .enableJoinLink(let value):
                        try container.encode(value)
                    case .disableJoinLink(let value):
                        try container.encode(value)
                    case .incomingJoinRequest(let value):
                        try container.encode(value)
                    case .approveJoinRequest(let value):
                        try container.encode(value)
                    case .rejectJoinRequest(let value):
                        try container.encode(value)
                    case .outgoingJoinRequest(let value):
                        try container.encode(value)
                    case .withdrawIncomingJoinRequest(let value):
                        try container.encode(value)
                    case .withdrawOutgoingJoinRequest(let value):
                        try container.encode(value)
                    case .readJoinRequests(let value):
                        try container.encode(value)
                    default:
                        break
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }
}
