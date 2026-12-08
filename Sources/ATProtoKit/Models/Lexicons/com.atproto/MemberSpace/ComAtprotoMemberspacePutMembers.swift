//
//  ComAtprotoMemberspacePutMembers.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.MemberSpace {

    /// A request body model for adding members to a space, or updating their access.
    ///
    /// - Note: According to the AT Protocol specifications: "Add members to a space, or update
    /// existing members' access, in a single commit. Requires auth as the space authority,
    /// implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.memberspace.putMembers`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/memberspace/putMembers.json
    public struct PutMembersRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// An array of members to add or update.
        ///
        /// - Important: Current maximum length is 100 items.
        public let members: [MemberDefinition]

        public init(space: String, members: [MemberDefinition]) {
            self.space = space
            self.members = members
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.space, forKey: .space)
            try container.truncatedEncode(self.members, forKey: .members, upToArrayLength: 100)
        }

        enum CodingKeys: String, CodingKey {
            case space
            case members
        }
    }
}
