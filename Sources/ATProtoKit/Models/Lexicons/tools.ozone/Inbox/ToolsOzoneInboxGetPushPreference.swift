//
//  ToolsOzoneInboxGetPushPreference.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// A definition model for getting a push notification preference of a recipient.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getPushPreference`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getPushPreference.json
    public struct GetPushPreference: Sendable, Codable {

        /// The category of a push notification preference.
        public enum Category: String, Sendable, Codable {

            /// Notifications about the outcomes of reports.
            case reports

            /// Notifications about moderation actions against the account or its content.
            case account

            /// Notifications about labels applied to or removed from the account or its content.
            case labels
        }
    }

    /// An output model for getting a push notification preference of a recipient.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getPushPreference`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getPushPreference.json
    public struct GetPushPreferenceOutput: Sendable, Codable {

        /// Indicates whether push notifications are enabled for the category.
        public let isEnabled: Bool

        enum CodingKeys: String, CodingKey {
            case isEnabled = "enabled"
        }
    }
}
