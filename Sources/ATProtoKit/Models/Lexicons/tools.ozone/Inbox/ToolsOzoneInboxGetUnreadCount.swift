//
//  ToolsOzoneInboxGetUnreadCount.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// A definition model for getting the number of unread items in the moderation inbox.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getUnreadCount`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getUnreadCount.json
    public struct GetUnreadCount: Sendable, Codable {

        /// The number of unread items in each section of the moderation inbox.
        public struct UnreadCounts: Sendable, Codable {

            /// The total number of unread items.
            public let total: Int

            /// The number of unread items in the reports section. Optional.
            public let reports: Int?

            /// The number of unread items in the subjects section. Optional.
            public let subjects: Int?

            /// The number of unread items in the account status section. Optional.
            public let accountStatus: Int?
        }
    }

    /// An output model for getting the number of unread items in the moderation inbox.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getUnreadCount`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getUnreadCount.json
    public struct GetUnreadCountOutput: Sendable, Codable {

        /// The number of unread items in each section of the moderation inbox.
        public let unreadCounts: GetUnreadCount.UnreadCounts
    }
}
