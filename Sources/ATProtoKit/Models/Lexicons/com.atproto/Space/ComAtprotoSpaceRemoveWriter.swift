//
//  ComAtprotoSpaceRemoveWriter.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A request body model for removing an account from a space's writer set.
    ///
    /// - Note: According to the AT Protocol specifications: "Remove an account from a space's
    /// writer set, as returned by listWriters. The removal is sent to registered syncers. The
    /// account is added back if it makes another authorized write to the space. Does nothing if
    /// the account is not in the writer set. Requires auth as the space authority, implemented
    /// by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.removeWriter`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/removeWriter.json
    public struct RemoveWriterRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The decentralized identifier (DID) of the repository to remove.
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
