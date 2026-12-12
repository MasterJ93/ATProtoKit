//
//  ToolsOzoneInboxGetNotificationPreferences.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// An output model for getting the moderation push notification preferences.
    ///
    /// - Note: According to the AT Protocol specifications: "Get moderation push notification
    /// preferences for report outcomes, account actions, and labeling. Returns all three
    /// categories, defaulting to enabled for an account without saved preferences."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getNotificationPreferences`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getNotificationPreferences.json
    public struct GetNotificationPreferencesOutput: Sendable, Codable {

        /// The moderation push notification preferences.
        public let preferences: NotificationPreferencesDefinition
    }
}
