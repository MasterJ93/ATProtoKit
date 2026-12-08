//
//  ComAtprotoMemberspaceListMembers.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.MemberSpace {

    /// An output model for listing the members of a space.
    ///
    /// - Note: According to the AT Protocol specifications: "List the members of a space with a
    /// memberspace policy. Requires auth as the space authority, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.memberspace.listMembers`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/memberspace/listMembers.json
    public struct ListMembersOutput: Sendable, Codable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of members.
        public let members: [MemberDefinition]
    }
}
