//
//  ComAtprotoMemberspaceRemoveMembers.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.MemberSpace {

    /// A request body model for removing members from a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Remove members from a space in a single
    /// commit. DIDs that are not members are ignored. Requires auth as the space authority,
    /// implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.memberspace.removeMembers`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/memberspace/removeMembers.json
    public struct RemoveMembersRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// An array of decentralized identifiers (DIDs) of the members to remove.
        ///
        /// - Important: Current maximum length is 100 items.
        public let dids: [String]

        public init(space: String, dids: [String]) {
            self.space = space
            self.dids = dids
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.space, forKey: .space)
            try container.truncatedEncode(self.dids, forKey: .dids, upToArrayLength: 100)
        }

        enum CodingKeys: String, CodingKey {
            case space
            case dids
        }
    }
}
