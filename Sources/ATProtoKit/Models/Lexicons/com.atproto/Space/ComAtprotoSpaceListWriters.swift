//
//  ComAtprotoSpaceListWriters.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// An output model for listing the repositories in a space's writer set.
    ///
    /// - Note: According to the AT Protocol specifications: "List the repos in a space's writer set,
    /// with the latest known state of each: its current revision, or its removal from the writer
    /// set. Requires a space credential, implemented by the space host."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listWriters`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listWriters.json
    public struct ListWritersOutput: Sendable, Codable {

        /// An array of the latest updates to each repository.
        ///
        /// - Note: According to the AT Protocol specifications: "The latest update to each repo,
        /// ordered by spaceRev, ascending. prevSpaceRev is not set."
        public let repositories: [RepositoriesUnion]

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        enum CodingKeys: String, CodingKey {
            case repositories = "repos"
            case cursor
        }

        // Unions
        /// A reference containing the list of updates to a repository.
        public enum RepositoriesUnion: ATUnionProtocol {

            /// A repository that advanced to a new revision.
            case repositoryWrite(ComAtprotoLexicon.Space.RepositoryWriteDefinition)

            /// A repository that was removed from the writer set.
            case repositoryRemoved(ComAtprotoLexicon.Space.RepositoryRemovedDefinition)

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
