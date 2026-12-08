//
//  ToolsOzoneInboxAckPushNotifications.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// A definition model for acknowledging claimed push notifications.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.ackPushNotifications`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/ackPushNotifications.json
    public struct AcknowledgePushNotifications: Sendable, Codable {

        /// A claimed push notification to acknowledge.
        public struct Item: Sendable, Codable {

            /// The ID of the push notification.
            public let id: Int

            /// The lease token returned when the push notification was claimed.
            public let leaseToken: String

            public init(id: Int, leaseToken: String) {
                self.id = id
                self.leaseToken = leaseToken
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.id = try container.decode(Int.self, forKey: .id)
                self.leaseToken = try container.decode(String.self, forKey: .leaseToken)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.id, forKey: .id)
                try container.truncatedEncode(self.leaseToken, forKey: .leaseToken, upToCharacterLength: 64)
            }

            enum CodingKeys: CodingKey {
                case id
                case leaseToken
            }
        }
    }

    /// A request body model for acknowledging claimed push notifications.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.ackPushNotifications`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/ackPushNotifications.json
    public struct AcknowledgePushNotificationsRequestBody: Sendable, Codable {

        /// An array of claimed push notifications to acknowledge.
        public let items: [AcknowledgePushNotifications.Item]

        public init(items: [AcknowledgePushNotifications.Item]) {
            self.items = items
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.items = try container.decode([AcknowledgePushNotifications.Item].self, forKey: .items)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.truncatedEncode(self.items, forKey: .items, upToArrayLength: 100)
        }

        enum CodingKeys: CodingKey {
            case items
        }
    }

    /// An output model for acknowledging claimed push notifications.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.ackPushNotifications`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/ackPushNotifications.json
    public struct AcknowledgePushNotificationsOutput: Sendable, Codable {

        /// An array of the IDs of the acknowledged push notifications.
        public let acknowledged: [Int]
    }
}
