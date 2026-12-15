//
//  ChatBskyActorDeclaration.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-19.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ChatBskyLexicon.Actor {

    /// A record model for a Bluesky chat account.
    ///
    /// - Note: According to the AT Protocol specifications: "A declaration of a Bluesky
    /// chat account."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.actor.declaration`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/chat/bsky/actor/declaration.json
    public struct DeclarationRecord: ATRecordProtocol, Sendable {

        /// The identifier of the lexicon.
        ///
        /// - Warning: The value must not change.
        public static let type: String = "chat.bsky.actor.declaration"

        /// Establishes a rule for who can message the user account.
        public let allowIncoming: AllIncoming

        /// Establishes a rule for who can invite the user account to group conversations. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Declaration about group chat
        /// invitation preferences for the record owner."
        public let allowGroupInvites: AllIncoming?

        public init(allowIncoming: AllIncoming, allowGroupInvites: AllIncoming? = nil) {
            self.allowIncoming = allowIncoming
            self.allowGroupInvites = allowGroupInvites
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.allowIncoming = try container.decode(ChatBskyLexicon.Actor.DeclarationRecord.AllIncoming.self, forKey: .allowIncoming)
            self.allowGroupInvites = try container.decodeIfPresent(ChatBskyLexicon.Actor.DeclarationRecord.AllIncoming.self, forKey: .allowGroupInvites)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(Self.type, forKey: .type)
            try container.encode(self.allowIncoming, forKey: .allowIncoming)
            try container.encodeIfPresent(self.allowGroupInvites, forKey: .allowGroupInvites)
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
            case allowIncoming
            case allowGroupInvites
        }

        // Enums
        /// A rule that states who can message the user account.
        public enum AllIncoming: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

            /// Indicates that anyone can message the user account.
            case all

            /// Indicates that no one can message the user account.
            case none

            /// Indicates that only people who the user account follows can message
            /// the user account.
            case following

            /// An unknown value that the object may contain.
            case unknownValue(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .all:
                        return "all"
                    case .none:
                        return "none"
                    case .following:
                        return "following"
                    case .unknownValue(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "all":
                        self = .all
                    case "none":
                        self = .none
                    case "following":
                        self = .following
                    default:
                        self = .unknownValue(rawValue)
                }
            }
        }
    }
}
