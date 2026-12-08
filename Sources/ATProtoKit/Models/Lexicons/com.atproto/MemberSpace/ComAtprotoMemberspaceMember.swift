//
//  ComAtprotoMemberspaceMember.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.MemberSpace {

    /// A record model for a published entry in a space's member list.
    ///
    /// - Note: According to the AT Protocol specifications: "A published entry in a space's member
    /// list, keyed by the member's DID. Only authoritative in the space authority's repo."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.memberspace.member`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/memberspace/member.json
    public struct MemberRecord: ATRecordProtocol, Sendable {

        /// The identifier of the lexicon.
        ///
        /// - Warning: The value must not change.
        public static let type: String = "com.atproto.memberspace.member"

        /// Indicates whether the member can read the space.
        public let canRead: Bool

        /// Indicates whether the member can write to the space.
        public let canWrite: Bool

        public init(canRead: Bool, canWrite: Bool) {
            self.canRead = canRead
            self.canWrite = canWrite
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.canRead = try container.decode(Bool.self, forKey: .canRead)
            self.canWrite = try container.decode(Bool.self, forKey: .canWrite)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(Self.type, forKey: .type)
            try container.encode(self.canRead, forKey: .canRead)
            try container.encode(self.canWrite, forKey: .canWrite)
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
            case canRead = "read"
            case canWrite = "write"
        }
    }
}
