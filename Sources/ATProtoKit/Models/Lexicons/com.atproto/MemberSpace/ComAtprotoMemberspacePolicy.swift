//
//  ComAtprotoMemberspacePolicy.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.MemberSpace {

    /// The main data model definition for a space policy that grants access based on a member list.
    ///
    /// - Note: According to the AT Protocol specifications: "Space policy that grants access based on
    /// a member list."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.memberspace.policy`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/memberspace/policy.json
    public struct Policy: Sendable, Codable, Equatable, Hashable {

        /// Indicates whether anyone can read the space. Optional. Defaults to `false`.
        ///
        /// - Note: According to the AT Protocol specifications: "If true, anyone may read the space.
        /// Otherwise, only members with read access."
        public let isPublicRead: Bool?

        /// Indicates whether any account's writes are tracked in the writer set. Optional.
        /// Defaults to `false`.
        ///
        /// - Note: According to the AT Protocol specifications: "If true, any account's writes are
        /// tracked in the writer set, except members without write access. Otherwise, only members
        /// with write access."
        public let isPublicWrite: Bool?

        /// An array of OAuth client IDs of the apps that can read the space. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "If set, only these apps (by OAuth
        /// client ID) may read the space."
        public let allowedApps: [String]?

        /// Indicates whether the policy should be published in the space. Optional. Defaults to `false`.
        ///
        /// - Note: According to the AT Protocol specifications: "Publish the policy as a
        /// com.atproto.space.policy record in the space."
        public let shouldPublishPolicy: Bool?

        /// Indicates whether the member list should be published in the space. Optional.
        /// Defaults to `false`.
        ///
        /// - Note: According to the AT Protocol specifications: "Publish the member list as
        /// com.atproto.memberspace.member records in the space."
        public let shouldPublishMembers: Bool?

        public init(
            isPublicRead: Bool? = nil,
            isPublicWrite: Bool? = nil,
            allowedApps: [String]? = nil,
            shouldPublishPolicy: Bool? = nil,
            shouldPublishMembers: Bool? = nil
        ) {
            self.isPublicRead = isPublicRead
            self.isPublicWrite = isPublicWrite
            self.allowedApps = allowedApps
            self.shouldPublishPolicy = shouldPublishPolicy
            self.shouldPublishMembers = shouldPublishMembers
        }

        enum CodingKeys: String, CodingKey {
            case isPublicRead = "publicRead"
            case isPublicWrite = "publicWrite"
            case allowedApps
            case shouldPublishPolicy = "publishPolicy"
            case shouldPublishMembers = "publishMembers"
        }
    }
}
