//
//  ToolsOzoneInboxGetAccountStatus.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// An output model for getting the account's standing with the moderation service.
    ///
    /// - Note: According to the AT Protocol specifications: "Get the authenticated account's
    /// current standing with this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getAccountStatus`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getAccountStatus.json
    public struct GetAccountStatusOutput: Sendable, Codable {

        /// The decentralized identifier (DID) of the moderation service.
        ///
        /// - Note: According to the AT Protocol specifications: "DID of the moderation service
        /// returning this status."
        public let sourceDID: String

        /// The standing of the account.
        public let standing: Standing

        /// Indicates whether the account currently has any active strikes. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Whether the account currently has
        /// any active strikes."
        public let hasActiveStrikes: Bool?

        /// The current takedown or suspension of the account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Current account takedown or
        /// suspension, independent of strike standing."
        public let enforcement: EnforcementViewDefinition?

        /// The date and time of the newest update used to derive the standing.
        ///
        /// - Note: According to the AT Protocol specifications: "Newest account-status update or
        /// strike timestamp used to derive this standing, or the Unix epoch when neither exists.
        /// This is not a standing-transition timestamp; expiry can change standing without
        /// changing this value."
        public let updatedAt: Date

        /// The date and time the current suspension expires. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Time at which the current
        /// suspension expires. Present only for a temporary suspension."
        public let expiresAt: Date?

        public init(sourceDID: String, standing: Standing, hasActiveStrikes: Bool? = nil,
                    enforcement: EnforcementViewDefinition? = nil, updatedAt: Date, expiresAt: Date? = nil) {
            self.sourceDID = sourceDID
            self.standing = standing
            self.hasActiveStrikes = hasActiveStrikes
            self.enforcement = enforcement
            self.updatedAt = updatedAt
            self.expiresAt = expiresAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.sourceDID = try container.decode(String.self, forKey: .sourceDID)
            self.standing = try container.decode(Standing.self, forKey: .standing)
            self.hasActiveStrikes = try container.decodeIfPresent(Bool.self, forKey: .hasActiveStrikes)
            self.enforcement = try container.decodeIfPresent(EnforcementViewDefinition.self, forKey: .enforcement)
            self.updatedAt = try container.decodeDate(forKey: .updatedAt)
            self.expiresAt = try container.decodeDateIfPresent(forKey: .expiresAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.sourceDID, forKey: .sourceDID)
            try container.encode(self.standing, forKey: .standing)
            try container.encodeIfPresent(self.hasActiveStrikes, forKey: .hasActiveStrikes)
            try container.encodeIfPresent(self.enforcement, forKey: .enforcement)
            try container.encodeDate(self.updatedAt, forKey: .updatedAt)
            try container.encodeDateIfPresent(self.expiresAt, forKey: .expiresAt)
        }

        enum CodingKeys: String, CodingKey {
            case sourceDID = "src"
            case standing
            case hasActiveStrikes
            case enforcement
            case updatedAt
            case expiresAt
        }
    }
}
