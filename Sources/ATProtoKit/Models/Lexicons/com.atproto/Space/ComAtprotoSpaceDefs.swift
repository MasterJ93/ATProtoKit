//
//  ComAtprotoSpaceDefs.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A definition model for a commit of a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Commit to the current state of a space
    /// repo. Not signed; authenticated by the repo host with a MAC instead."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/defs.json
    public struct CommitDefinition: Sendable, Codable {

        /// The version number of the commit format.
        ///
        /// - Note: According to the AT Protocol specifications: "Commit format version, currently 1."
        public let version: Int

        /// The decentralized identifier (DID) of the repository.
        public let repositoryDID: String

        /// The reference of the space.
        public let space: String

        /// The revision of the repository.
        public let revision: String

        /// The digest of the repository's state.
        ///
        /// - Note: According to the AT Protocol specifications: "SHA-256 digest of the repo's
        /// LtHash state."
        public let data: Data

        public init(version: Int, repositoryDID: String, space: String, revision: String, data: Data) {
            self.version = version
            self.repositoryDID = repositoryDID
            self.space = space
            self.revision = revision
            self.data = data
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.version = try container.decode(Int.self, forKey: .version)
            self.repositoryDID = try container.decode(String.self, forKey: .repositoryDID)
            self.space = try container.decode(String.self, forKey: .space)
            self.revision = try container.decode(String.self, forKey: .revision)
            self.data = try container.decodeBytes(forKey: .data)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.version, forKey: .version)
            try container.encode(self.repositoryDID, forKey: .repositoryDID)
            try container.encode(self.space, forKey: .space)
            try container.encode(self.revision, forKey: .revision)
            try container.encodeBytes(self.data, forKey: .data)
        }

        enum CodingKeys: String, CodingKey {
            case version = "ver"
            case repositoryDID = "repo"
            case space
            case revision = "rev"
            case data
        }
    }

    /// A definition model for a repository in the space that advanced to a new revision.
    ///
    /// - Note: According to the AT Protocol specifications: "A repo in the space advanced to a
    /// new revision."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/defs.json
    public struct RepositoryWriteDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the repository.
        public let repositoryDID: String

        /// The revision of the repository.
        public let repositoryRevision: String

        /// The digest of the repository's state.
        ///
        /// - Note: According to the AT Protocol specifications: "SHA-256 digest of the repo's
        /// LtHash state."
        public let data: Data

        /// The revision of the space at which this update was sequenced.
        ///
        /// - Note: According to the AT Protocol specifications: "The space revision at which this
        /// update was sequenced."
        public let spaceRevision: String

        /// The revision of the space before this update. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The space revision before this
        /// update, if any. Set in notifySpaceUpdate, where a gap indicates missed notifications,
        /// which can be recovered with listWriters."
        public let previousSpaceRevision: String?

        public init(repositoryDID: String, repositoryRevision: String, data: Data, spaceRevision: String, previousSpaceRevision: String? = nil) {
            self.repositoryDID = repositoryDID
            self.repositoryRevision = repositoryRevision
            self.data = data
            self.spaceRevision = spaceRevision
            self.previousSpaceRevision = previousSpaceRevision
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.repositoryDID = try container.decode(String.self, forKey: .repositoryDID)
            self.repositoryRevision = try container.decode(String.self, forKey: .repositoryRevision)
            self.data = try container.decodeBytes(forKey: .data)
            self.spaceRevision = try container.decode(String.self, forKey: .spaceRevision)
            self.previousSpaceRevision = try container.decodeIfPresent(String.self, forKey: .previousSpaceRevision)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.repositoryDID, forKey: .repositoryDID)
            try container.encode(self.repositoryRevision, forKey: .repositoryRevision)
            try container.encodeBytes(self.data, forKey: .data)
            try container.encode(self.spaceRevision, forKey: .spaceRevision)
            try container.encodeIfPresent(self.previousSpaceRevision, forKey: .previousSpaceRevision)
        }

        enum CodingKeys: String, CodingKey {
            case repositoryDID = "repo"
            case repositoryRevision = "repoRev"
            case data
            case spaceRevision = "spaceRev"
            case previousSpaceRevision = "prevSpaceRev"
        }
    }

    /// A definition model for a repository that was removed from the writer set.
    ///
    /// - Note: According to the AT Protocol specifications: "A repo was removed from the
    /// writer set."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/defs.json
    public struct RepositoryRemovedDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the repository.
        public let repositoryDID: String

        /// The revision of the space at which this update was sequenced.
        ///
        /// - Note: According to the AT Protocol specifications: "The space revision at which this
        /// update was sequenced."
        public let spaceRevision: String

        /// The revision of the space before this update. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The space revision before this
        /// update, if any. Set in notifySpaceUpdate, where a gap indicates missed notifications,
        /// which can be recovered with listWriters."
        public let previousSpaceRevision: String?

        public init(repositoryDID: String, spaceRevision: String, previousSpaceRevision: String? = nil) {
            self.repositoryDID = repositoryDID
            self.spaceRevision = spaceRevision
            self.previousSpaceRevision = previousSpaceRevision
        }

        enum CodingKeys: String, CodingKey {
            case repositoryDID = "repo"
            case spaceRevision = "spaceRev"
            case previousSpaceRevision = "prevSpaceRev"
        }
    }
}
