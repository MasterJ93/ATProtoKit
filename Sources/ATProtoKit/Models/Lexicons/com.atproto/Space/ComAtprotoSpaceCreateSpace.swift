//
//  ComAtprotoSpaceCreateSpace.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A request body model for creating a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Create a new space, with the
    /// authenticated account as its authority. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.createSpace`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/createSpace.json
    public struct CreateSpaceRequestBody: Sendable, Codable {

        /// The Namespaced Identifier (NSID) of the space type.
        public let spaceType: String

        /// The key of the space. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Space key. Generated as a TID if
        /// not provided."
        public let spaceKey: String?

        /// The policy of the space.
        ///
        /// - Note: According to the AT Protocol specifications: "PDSes must support all of the listed
        /// policies. Other space hosts may support only some of them, and any host may support
        /// policies beyond those listed."
        public let policy: PolicyUnion

        public init(spaceType: String, spaceKey: String? = nil, policy: PolicyUnion) {
            self.spaceType = spaceType
            self.spaceKey = spaceKey
            self.policy = policy
        }

        enum CodingKeys: String, CodingKey {
            case spaceType
            case spaceKey = "skey"
            case policy
        }
    }

    /// An output model for creating a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Create a new space, with the
    /// authenticated account as its authority. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.createSpace`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/createSpace.json
    public struct CreateSpaceOutput: Sendable, Codable {

        /// The reference of the space.
        public let space: String
    }
}
