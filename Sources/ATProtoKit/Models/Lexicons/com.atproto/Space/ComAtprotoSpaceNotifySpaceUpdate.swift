//
//  ComAtprotoSpaceNotifySpaceUpdate.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// The main data model definition for notifying a syncing service of an update to a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Notify a syncing service of an update to
    /// a space. Sent by the space host to the notification endpoint registered through
    /// authorizeSpaceSync."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.notifySpaceUpdate`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/notifySpaceUpdate.json
    public struct NotifySpaceUpdate: Sendable, Codable {

        /// A data model definition for a deleted space.
        ///
        /// - Note: According to the AT Protocol specifications: "The space has been deleted. Confirm
        /// with authorizeSpaceSync before dropping its data."
        ///
        /// - SeeAlso: This is based on the [`com.atproto.space.notifySpaceUpdate`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/notifySpaceUpdate.json
        public struct SpaceDeleted: Sendable, Codable {

            public init() {}
        }

        /// A data model definition for an expired registration.
        ///
        /// - Note: According to the AT Protocol specifications: "The endpoint's registration has
        /// expired. Sent in place of the first update after expiry. Call authorizeSpaceSync to keep
        /// receiving notifications."
        ///
        /// - SeeAlso: This is based on the [`com.atproto.space.notifySpaceUpdate`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/notifySpaceUpdate.json
        public struct RegistrationExpired: Sendable, Codable {

            /// The current revision of the space.
            public let spaceRevision: String

            public init(spaceRevision: String) {
                self.spaceRevision = spaceRevision
            }

            enum CodingKeys: String, CodingKey {
                case spaceRevision = "spaceRev"
            }
        }
    }

    /// A request body model for notifying a syncing service of an update to a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Notify a syncing service of an update to
    /// a space. Sent by the space host to the notification endpoint registered through
    /// authorizeSpaceSync."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.notifySpaceUpdate`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/notifySpaceUpdate.json
    public struct NotifySpaceUpdateRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The token the endpoint was registered with.
        ///
        /// - Note: According to the AT Protocol specifications: "The token the endpoint was
        /// registered with."
        ///
        /// - Important: Current maximum length is 512 characters.
        public let token: String

        /// The update to the space.
        public let update: UpdateUnion

        public init(space: String, token: String, update: UpdateUnion) {
            self.space = space
            self.token = token
            self.update = update
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.space, forKey: .space)
            try container.truncatedEncode(self.token, forKey: .token, upToCharacterLength: 512)
            try container.encode(self.update, forKey: .update)
        }

        enum CodingKeys: String, CodingKey {
            case space
            case token
            case update
        }

        // Unions
        /// A reference containing the list of updates to a space.
        public enum UpdateUnion: ATUnionProtocol {

            /// A repository that advanced to a new revision.
            case repositoryWrite(ComAtprotoLexicon.Space.RepositoryWriteDefinition)

            /// A repository that was removed from the writer set.
            case repositoryRemoved(ComAtprotoLexicon.Space.RepositoryRemovedDefinition)

            /// A deleted space.
            case spaceDeleted(ComAtprotoLexicon.Space.NotifySpaceUpdate.SpaceDeleted)

            /// An expired registration.
            case registrationExpired(ComAtprotoLexicon.Space.NotifySpaceUpdate.RegistrationExpired)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "com.atproto.space.defs#repoWrite":
                        self = .repositoryWrite(try ComAtprotoLexicon.Space.RepositoryWriteDefinition(from: decoder))
                    case "com.atproto.space.defs#repoRemoved":
                        self = .repositoryRemoved(try ComAtprotoLexicon.Space.RepositoryRemovedDefinition(from: decoder))
                    case "com.atproto.space.notifySpaceUpdate#spaceDeleted":
                        self = .spaceDeleted(try ComAtprotoLexicon.Space.NotifySpaceUpdate.SpaceDeleted(from: decoder))
                    case "com.atproto.space.notifySpaceUpdate#registrationExpired":
                        self = .registrationExpired(try ComAtprotoLexicon.Space.NotifySpaceUpdate.RegistrationExpired(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .repositoryWrite(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.space.defs#repoWrite", forKey: .type)
                        try value.encode(to: encoder)
                    case .repositoryRemoved(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.space.defs#repoRemoved", forKey: .type)
                        try value.encode(to: encoder)
                    case .spaceDeleted(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.space.notifySpaceUpdate#spaceDeleted", forKey: .type)
                        try value.encode(to: encoder)
                    case .registrationExpired(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.space.notifySpaceUpdate#registrationExpired", forKey: .type)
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
