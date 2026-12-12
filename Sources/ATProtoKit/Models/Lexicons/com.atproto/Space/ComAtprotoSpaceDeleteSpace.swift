//
//  ComAtprotoSpaceDeleteSpace.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A request body model for deleting a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Delete a space, along with the
    /// authority's space repo. Requires auth as the space authority, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.deleteSpace`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/deleteSpace.json
    public struct DeleteSpaceRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        public init(space: String) {
            self.space = space
        }
    }
}
