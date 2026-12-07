//
//  ToolsOzoneInboxListActionedSubjects.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// A definition model for listing the account's subjects with moderation actions.
    ///
    /// - Note: According to the AT Protocol specifications: "List subjects belonging to the
    /// authenticated account that have moderation actions from this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.listActionedSubjects`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/listActionedSubjects.json
    public struct ListActionedSubjects: Sendable, Codable {

        /// The filter for the subject activity.
        public enum Filter: String, Sendable, Codable {

            /// All subjects.
            case all

            /// Subjects whose latest appeal report is not closed.
            case pending

            /// Subjects whose latest appeal report is closed.
            case resolved

            /// Subjects updated after the subjects section was last seen.
            case unread
        }

        /// The sort field for the results.
        public enum SortField: String, Sendable, Codable {

            /// Sort by creation date.
            case createdAt

            /// Sort by last update date.
            case updatedAt
        }

        /// The sort direction for the results.
        public enum SortDirection: String, Sendable, Codable {

            /// Ascending order.
            case ascending = "asc"

            /// Descending order.
            case descending = "desc"
        }
    }

    /// An output model for listing the account's subjects with moderation actions.
    ///
    /// - Note: According to the AT Protocol specifications: "List subjects belonging to the
    /// authenticated account that have moderation actions from this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.listActionedSubjects`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/listActionedSubjects.json
    public struct ListActionedSubjectsOutput: Sendable, Codable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of subjects with moderation actions.
        public let subjects: [SubjectViewDefinition]
    }
}
