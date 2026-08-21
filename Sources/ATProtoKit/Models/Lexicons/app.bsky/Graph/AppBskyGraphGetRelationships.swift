//
//  AppBskyGraphGetRelationships.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-19.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.Graph {

    /// An output model for the public relationship between two user accounts.
    ///
    /// - Note: According to the AT Protocol specifications: "Enumerates public relationships between
    /// one account, and a list of other accounts. Does not require auth."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.getRelationships`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/getRelationships.json
    public struct GetRelationshipsOutput: Sendable, Codable {

        /// The decentralized identifier (DID) of the user account.
        public let actorDID: String?

        /// The metadata containing the relationship between mutliple user accounts.
        public let relationships: [RelationshipsUnion]

        enum CodingKeys: String, CodingKey {
            case actorDID = "actor"
            case relationships
        }

        // Unions
        /// The metadata containing the relationship between mutliple user accounts.
        public enum RelationshipsUnion: ATUnionProtocol {

            /// The relationship between two user accounts.
            case relationship(AppBskyLexicon.Graph.RelationshipDefinition)

            /// Indicates the user account is not found.
            case notFoundActor(AppBskyLexicon.Graph.NotFoundActorDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.graph.defs#relationship":
                        self = .relationship(try AppBskyLexicon.Graph.RelationshipDefinition(from: decoder))
                    case "app.bsky.graph.defs#notFoundActor":
                        self = .notFoundActor(try AppBskyLexicon.Graph.NotFoundActorDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .relationship(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.graph.defs#relationship", forKey: .type)
                        try value.encode(to: encoder)
                    case .notFoundActor(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.graph.defs#notFoundActor", forKey: .type)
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
