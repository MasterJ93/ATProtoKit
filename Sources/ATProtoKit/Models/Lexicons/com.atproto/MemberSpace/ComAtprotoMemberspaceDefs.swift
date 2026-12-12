//
//  ComAtprotoMemberspaceDefs.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.MemberSpace {

    /// A definition model for a member of a space.
    ///
    /// - SeeAlso: This is based on the [`com.atproto.memberspace.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/memberspace/defs.json
    public struct MemberDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the member.
        public let did: String

        /// Indicates whether the member can read the space.
        public let canRead: Bool

        /// Indicates whether the member can write to the space.
        public let canWrite: Bool

        public init(did: String, canRead: Bool, canWrite: Bool) {
            self.did = did
            self.canRead = canRead
            self.canWrite = canWrite
        }

        enum CodingKeys: String, CodingKey {
            case did
            case canRead = "read"
            case canWrite = "write"
        }
    }
}
