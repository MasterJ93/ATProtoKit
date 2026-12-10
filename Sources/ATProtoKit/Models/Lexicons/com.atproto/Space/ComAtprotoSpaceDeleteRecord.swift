//
//  ComAtprotoSpaceDeleteRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A request body model for deleting a record from a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Delete a record from a space repo, or
    /// ensure it doesn't exist. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.deleteRecord`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/deleteRecord.json
    public struct DeleteRecordRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The decentralized identifier (DID) of the repository.
        public let repositoryDID: String

        /// The Namespaced Identifier (NSID) of the record collection.
        public let collection: String        /// The record key of the record.
        public let recordKey: String

        public init(space: String, repositoryDID: String, collection: String, recordKey: String) {
            self.space = space
            self.repositoryDID = repositoryDID
            self.collection = collection
            self.recordKey = recordKey
        }

        enum CodingKeys: String, CodingKey {
            case space
            case repositoryDID = "repo"
            case collection
            case recordKey = "rkey"
        }
    }
}
