//
//  ToolsOzoneInboxClaimPushNotifications.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// A definition model for claiming pending push notifications.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.claimPushNotifications`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/claimPushNotifications.json
    public struct ClaimPushNotifications: Sendable, Codable {

        /// A claimed push notification.
        public struct Item: Sendable, Codable {

            /// The ID of the push notification.
            public let id: Int

            /// The lease token used to acknowledge the push notification.
            public let leaseToken: String

            /// The decentralized identifier (DID) of the recipient.
            public let recipientDID: String

            /// The reason for the push notification.
            public let reason: String

            /// The category of the push notification.
            public let category: Category

            /// The target of the push notification.
            public let target: NotificationTargetUnion

            /// The original duration of an account suspension, in hours. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Original duration of an
            /// account suspension, when available."
            public let suspensionDurationHours: Int?

            /// The date and time the push notification was created.
            public let createdAt: Date

            public init(id: Int, leaseToken: String, recipientDID: String, reason: String, category: Category,
                        target: NotificationTargetUnion, suspensionDurationHours: Int? = nil, createdAt: Date) {
                self.id = id
                self.leaseToken = leaseToken
                self.recipientDID = recipientDID
                self.reason = reason
                self.category = category
                self.target = target
                self.suspensionDurationHours = suspensionDurationHours
                self.createdAt = createdAt
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.id = try container.decode(Int.self, forKey: .id)
                self.leaseToken = try container.decode(String.self, forKey: .leaseToken)
                self.recipientDID = try container.decode(String.self, forKey: .recipientDID)
                self.reason = try container.decode(String.self, forKey: .reason)
                self.category = try container.decode(Category.self, forKey: .category)
                self.target = try container.decode(NotificationTargetUnion.self, forKey: .target)
                self.suspensionDurationHours = try container.decodeIfPresent(Int.self, forKey: .suspensionDurationHours)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.id, forKey: .id)
                try container.encode(self.leaseToken, forKey: .leaseToken)
                try container.encode(self.recipientDID, forKey: .recipientDID)
                try container.encode(self.reason, forKey: .reason)
                try container.encode(self.category, forKey: .category)
                try container.encode(self.target, forKey: .target)
                try container.encodeIfPresent(self.suspensionDurationHours, forKey: .suspensionDurationHours)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
            }

            enum CodingKeys: String, CodingKey {
                case id
                case leaseToken
                case recipientDID = "recipientDid"
                case reason
                case category
                case target
                case suspensionDurationHours
                case createdAt
            }

            // Enums
            /// The category of a push notification.
            public enum Category: Sendable, Codable, ATLexiconKnownValue {

                /// Notifications about the outcomes of reports.
                case reports

                /// Notifications about moderation actions against the account or its content.
                case account

                /// Notifications about labels applied to or removed from the account or
                /// its content.
                case labels

                /// An unknown value that the object may contain.
                case unknown(String)

                public var rawValue: String {
                    switch self {
                        case .reports:
                            return "reports"
                        case .account:
                            return "account"
                        case .labels:
                            return "labels"
                        case .unknown(let value):
                            return value
                    }
                }

                public init(rawValue: String) {
                    switch rawValue {
                        case "reports":
                            self = .reports
                        case "account":
                            self = .account
                        case "labels":
                            self = .labels
                        default:
                            self = .unknown(rawValue)
                    }
                }
            }
        }
    }

    /// A request body model for claiming pending push notifications.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.claimPushNotifications`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/claimPushNotifications.json
    public struct ClaimPushNotificationsRequestBody: Sendable, Codable {

        /// The number of push notifications to claim. Optional.
        public let limit: Int?

        public init(limit: Int? = nil) {
            self.limit = limit
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.limit = try container.decodeIfPresent(Int.self, forKey: .limit)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.limit, forKey: .limit)
        }

        enum CodingKeys: CodingKey {
            case limit
        }
    }

    /// An output model for claiming pending push notifications.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.claimPushNotifications`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/claimPushNotifications.json
    public struct ClaimPushNotificationsOutput: Sendable, Codable {

        /// The number of push notifications processed.
        public let processed: Int

        /// The number of push notifications that expired.
        public let expired: Int

        /// The number of push notifications that were suppressed.
        public let suppressed: Int

        /// An array of claimed push notifications.
        public let notifications: [ClaimPushNotifications.Item]
    }
}
