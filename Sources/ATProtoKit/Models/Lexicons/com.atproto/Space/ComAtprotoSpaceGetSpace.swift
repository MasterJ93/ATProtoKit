//
//  ComAtprotoSpaceGetSpace.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// An output model for getting a space and its policy.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a space and its policy. Requires auth
    /// as the space authority, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.getSpace`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/getSpace.json
    public struct GetSpaceOutput: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The policy of the space.
        ///
        /// - Note: According to the AT Protocol specifications: "PDSes must support all of the listed
        /// policies. Other space hosts may support only some of them, and any host may support
        /// policies beyond those listed."
        public let policy: PolicyUnion
    }
}
