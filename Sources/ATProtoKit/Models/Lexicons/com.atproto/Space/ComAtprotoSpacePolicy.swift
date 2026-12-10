//
//  ComAtprotoSpacePolicy.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A record model for a published copy of a space's policy.
    ///
    /// - Note: According to the AT Protocol specifications: "A published copy of a space's policy.
    /// Only authoritative in the space authority's repo."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.policy`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/policy.json
    public struct PolicyRecord: ATRecordProtocol, Sendable {

        /// The identifier of the lexicon.
        ///
        /// - Warning: The value must not change.
        public static let type: String = "com.atproto.space.policy"

        /// The policy of the space.
        ///
        /// - Note: According to the AT Protocol specifications: "PDSes must support all of the listed
        /// policies. Other space hosts may support only some of them, and any host may support
        /// policies beyond those listed."
        public let policy: PolicyUnion

        public init(policy: PolicyUnion) {
            self.policy = policy
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.policy = try container.decode(PolicyUnion.self, forKey: .policy)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(Self.type, forKey: .type)
            try container.encode(self.policy, forKey: .policy)
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
            case policy
        }
    }

    /// A reference containing the list of space policies.
    ///
    /// - Note: According to the AT Protocol specifications: "PDSes must support all of the listed
    /// policies. Other space hosts may support only some of them, and any host may support
    /// policies beyond those listed."
    public enum PolicyUnion: ATUnionProtocol, Equatable, Hashable {

        /// A space policy for personal data.
        case personalSpacePolicy(ComAtprotoLexicon.PersonalSpace.Policy)

        /// A space policy that grants access based on a member list.
        case memberSpacePolicy(ComAtprotoLexicon.MemberSpace.Policy)

        /// A space policy that delegates access decisions to an external app.
        case managedSpacePolicy(ComAtprotoLexicon.ManagedSpace.Policy)

        /// An unknown case.
        case unknown(String, [String: CodableValue])

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let type = try container.decodeIfPresent(String.self, forKey: .type)

            switch type {
                case "com.atproto.personalspace.policy":
                    self = .personalSpacePolicy(try ComAtprotoLexicon.PersonalSpace.Policy(from: decoder))
                case "com.atproto.memberspace.policy":
                    self = .memberSpacePolicy(try ComAtprotoLexicon.MemberSpace.Policy(from: decoder))
                case "com.atproto.managedspace.policy":
                    self = .managedSpacePolicy(try ComAtprotoLexicon.ManagedSpace.Policy(from: decoder))
                default:
                    let singleValueDecodingContainer = try decoder.singleValueContainer()
                    let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                    self = .unknown(type ?? "unknown", dictionary)
            }
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
                case .personalSpacePolicy(let value):
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encode("com.atproto.personalspace.policy", forKey: .type)
                    try value.encode(to: encoder)
                case .memberSpacePolicy(let value):
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encode("com.atproto.memberspace.policy", forKey: .type)
                    try value.encode(to: encoder)
                case .managedSpacePolicy(let value):
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encode("com.atproto.managedspace.policy", forKey: .type)
                    try value.encode(to: encoder)
                case .unknown(_, let dictionary):
                    var singleValueContainer = encoder.singleValueContainer()
                    try singleValueContainer.encode(dictionary)
            }
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
        }
    }
}
