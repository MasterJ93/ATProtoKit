//
//  ToolsOzoneInboxPutNotificationPreferences.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// A request body model for updating the moderation push notification preferences.
    ///
    /// - Note: According to the AT Protocol specifications: "Update the authenticated account's
    /// moderation push notification preferences. Only provided categories are updated; omitted
    /// categories retain their values. At least one category must be provided. Returns all three
    /// preferences. These preferences do not hide in-app inbox activity."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.putNotificationPreferences`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/putNotificationPreferences.json
    public struct PutNotificationPreferencesRequestBody: Sendable, Codable {

        /// Indicates whether to notify about the outcomes of reports filed by the
        /// account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Notify about outcomes of reports
        /// filed by the account."
        public let reports: Bool?

        /// Indicates whether to notify about moderation actions against the account or its
        /// content. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Notify about moderation actions
        /// against the account or its content, excluding labeling."
        public let account: Bool?

        /// Indicates whether to notify about labels applied to or removed from the account or its
        /// content. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Notify about labels applied to or
        /// removed from the account or its content."
        public let labels: Bool?

        public init(reports: Bool? = nil, account: Bool? = nil, labels: Bool? = nil) {
            self.reports = reports
            self.account = account
            self.labels = labels
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.reports = try container.decodeIfPresent(Bool.self, forKey: .reports)
            self.account = try container.decodeIfPresent(Bool.self, forKey: .account)
            self.labels = try container.decodeIfPresent(Bool.self, forKey: .labels)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.reports, forKey: .reports)
            try container.encodeIfPresent(self.account, forKey: .account)
            try container.encodeIfPresent(self.labels, forKey: .labels)
        }

        enum CodingKeys: CodingKey {
            case reports
            case account
            case labels
        }
    }

    /// An output model for updating the moderation push notification preferences.
    ///
    /// - Note: According to the AT Protocol specifications: "Update the authenticated account's
    /// moderation push notification preferences."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.putNotificationPreferences`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/putNotificationPreferences.json
    public struct PutNotificationPreferencesOutput: Sendable, Codable {

        /// The moderation push notification preferences.
        public let preferences: NotificationPreferencesDefinition
    }
}
