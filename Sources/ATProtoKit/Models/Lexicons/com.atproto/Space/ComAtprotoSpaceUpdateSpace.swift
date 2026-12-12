//
//  ComAtprotoSpaceUpdateSpace.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A request body model for replacing the policy of a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Replace the policy of a space. Changing
    /// to a different policy type discards state held by the previous policy, such as a member
    /// list. Requires auth as the space authority, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.updateSpace`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/updateSpace.json
    public struct UpdateSpaceRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The new policy of the space.
        ///
        /// - Note: According to the AT Protocol specifications: "PDSes must support all of the listed
        /// policies. Other space hosts may support only some of them, and any host may support
        /// policies beyond those listed."
        public let policy: PolicyUnion

        public init(space: String, policy: PolicyUnion) {
            self.space = space
            self.policy = policy
        }
    }
}
