//
//  ComAtprotoSpaceNotifyRepoUpdate.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A request body model for notifying the space host that a space repository has been updated.
    ///
    /// - Note: According to the AT Protocol specifications: "Notify the space host that a space
    /// repo has been updated. Sent by repo hosts, with service auth."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.notifyRepoUpdate`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/notifyRepoUpdate.json
    public struct NotifyRepositoryUpdateRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The decentralized identifier (DID) of the repository.
        public let repositoryDID: String

        /// The revision of the repository.
        public let repositoryRevision: String

        /// The digest of the repository's state.
        ///
        /// - Note: According to the AT Protocol specifications: "SHA-256 digest of the repo's
        /// LtHash state."
        public let data: Data

        public init(space: String, repositoryDID: String, repositoryRevision: String, data: Data) {
            self.space = space
            self.repositoryDID = repositoryDID
            self.repositoryRevision = repositoryRevision
            self.data = data
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.space = try container.decode(String.self, forKey: .space)
            self.repositoryDID = try container.decode(String.self, forKey: .repositoryDID)
            self.repositoryRevision = try container.decode(String.self, forKey: .repositoryRevision)
            self.data = try container.decodeBytes(forKey: .data)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.space, forKey: .space)
            try container.encode(self.repositoryDID, forKey: .repositoryDID)
            try container.encode(self.repositoryRevision, forKey: .repositoryRevision)
            try container.encodeBytes(self.data, forKey: .data)
        }

        enum CodingKeys: String, CodingKey {
            case space
            case repositoryDID = "repo"
            case repositoryRevision = "repoRev"
            case data
        }
    }
}
