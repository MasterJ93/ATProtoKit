//
//  ComAtprotoSpaceClearRecords.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A request body model for deleting all records in the user account's space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Delete all records in the authenticated
    /// account's space repo. In the space authority's repo, records published from the space's
    /// configuration (such as its policy) are kept. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.clearRecords`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/clearRecords.json
    public struct ClearRecordsRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The decentralized identifier (DID) of the repository.
        public let repositoryDID: String

        public init(space: String, repositoryDID: String) {
            self.space = space
            self.repositoryDID = repositoryDID
        }

        enum CodingKeys: String, CodingKey {
            case space
            case repositoryDID = "repo"
        }
    }
}
