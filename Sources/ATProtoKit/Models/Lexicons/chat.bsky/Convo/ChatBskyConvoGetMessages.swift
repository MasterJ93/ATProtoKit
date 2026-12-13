//
//  ChatBskyConvoGetMessages.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-19.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Conversation {

    /// An output model for getting messages.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.getMessages`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/chat/bsky/convo/getMessages.json
    public struct GetMessagesOutput: Sendable, Codable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of messages.
        public let messages: [MessagesUnion]

        // Unions
        /// An array of messages.
        public enum MessagesUnion: ATUnionProtocol {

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
}
