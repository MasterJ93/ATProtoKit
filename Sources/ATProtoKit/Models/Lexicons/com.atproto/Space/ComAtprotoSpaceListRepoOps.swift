//
//  ComAtprotoSpaceListRepoOps.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// The main data model definition for listing operations on a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "List operations on a space repo after a
    /// given revision. Used for incremental sync. Hosts may truncate the log, so use getRepo for a
    /// full sync. Responses are authenticated with a MAC. Requires auth as the repo's account or
    /// with a space credential; implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listRepoOps`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listRepoOps.json
    public struct ListRepositoryOperations: Sendable, Codable {

        /// A data model definition for an operation on a space repository.
        ///
        /// - Note: According to the AT Protocol specifications: "Operations that share a rev were
        /// applied in the same commit."
        ///
        /// - SeeAlso: This is based on the [`com.atproto.space.listRepoOps`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listRepoOps.json
        public struct OperationEntry: Sendable, Codable {

            /// The revision of the repository the operation was applied in.
            public let revision: String

            /// The Namespaced Identifier (NSID) of the record collection.
            public let collection: String

            /// The record key of the record.
            public let recordKey: String

            /// The CID of the record after the operation.
            ///
            /// - Note: According to the AT Protocol specifications: "CID of the record after the
            /// operation. Null for deletes."
            public let cid: String?

            /// The CID of the record before the operation.
            ///
            /// - Note: According to the AT Protocol specifications: "CID of the record before the
            /// operation. Null for creates."
            public let previousCID: String?

            /// The value of the record. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Omitted for deletes, if
            /// excludeValues is set, or if the record has since changed."
            public let value: UnknownType?

            enum CodingKeys: String, CodingKey {
                case revision = "rev"
                case collection
                case recordKey = "rkey"
                case cid
                case previousCID = "prev"
                case value
            }
        }
    }

    /// An output model for listing operations on a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "List operations on a space repo after a
    /// given revision. Used for incremental sync. Hosts may truncate the log, so use getRepo for a
    /// full sync. Responses are authenticated with a MAC. Requires auth as the repo's account or
    /// with a space credential; implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listRepoOps`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listRepoOps.json
    public struct ListRepositoryOperationsOutput: Sendable, Codable {

        /// An array of operations.
        public let operations: [ListRepositoryOperations.OperationEntry]

        /// The current commit of the repository.
        ///
        /// - Note: According to the AT Protocol specifications: "The repo's current commit. A syncer
        /// compares it against its own set hash once it has applied the last page, which has
        /// no cursor."
        public let commit: CommitDefinition

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        enum CodingKeys: String, CodingKey {
            case operations = "ops"
            case commit
            case cursor
        }
    }
}
