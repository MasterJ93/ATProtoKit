//
//  ToolsOzoneInboxListNotifications.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// An output model for listing the moderation inbox notifications.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.listNotifications`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/listNotifications.json
    public struct ListNotificationsOutput: Sendable, Codable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of moderation inbox notifications.
        public let notifications: [NotificationDefinition]
    }
}
