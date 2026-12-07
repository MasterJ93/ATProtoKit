//
//  ToolsOzoneInboxListReports.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// A definition model for listing moderation reports submitted by the account.
    ///
    /// - Note: According to the AT Protocol specifications: "List moderation reports submitted by
    /// the authenticated account to this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.listReports`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/listReports.json
    public struct ListReports: Sendable, Codable {

        /// A moderation report submitted by the account.
        public struct ReportView: Sendable, Codable {

            /// The decentralized identifier (DID) of the moderation service.
            ///
            /// - Note: According to the AT Protocol specifications: "DID of the moderation service
            /// that received the report."
            public let sourceDID: String

            /// The ID of the report.
            ///
            /// - Note: According to the AT Protocol specifications: "Report ID (report table ID),
            /// used by getReport and Ozone's report detail page."
            public let id: Int

            /// Indicates whether the account has read the report's latest activity.
            public let isRead: Bool

            /// The reason type of the report.
            ///
            /// - Note: According to the AT Protocol specifications: "The exact fully-qualified
            /// reason NSID submitted with and stored on the report."
            public let reasonType: String

            /// The reason for the report. Optional.
            public let reason: String?

            /// The public action taken when the report was resolved. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Public action associated with
            /// this report's transition to resolved. See the public action vocabulary table."
            public let lastActionTaken: String?

            /// The scope of the action. Optional.
            public let scope: Scope?

            /// The subject of the report.
            public let subject: ReportSubjectUnion

            /// The status of the report.
            public let status: ReportStatus

            /// The date and time the report was created.
            public let createdAt: Date

            /// The date and time the report was last updated.
            public let updatedAt: Date

            public init(sourceDID: String, id: Int, isRead: Bool, reasonType: String, reason: String? = nil,
                        lastActionTaken: String? = nil, scope: Scope? = nil, subject: ReportSubjectUnion,
                        status: ReportStatus, createdAt: Date, updatedAt: Date) {
                self.sourceDID = sourceDID
                self.id = id
                self.isRead = isRead
                self.reasonType = reasonType
                self.reason = reason
                self.lastActionTaken = lastActionTaken
                self.scope = scope
                self.subject = subject
                self.status = status
                self.createdAt = createdAt
                self.updatedAt = updatedAt
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.sourceDID = try container.decode(String.self, forKey: .sourceDID)
                self.id = try container.decode(Int.self, forKey: .id)
                self.isRead = try container.decode(Bool.self, forKey: .isRead)
                self.reasonType = try container.decode(String.self, forKey: .reasonType)
                self.reason = try container.decodeIfPresent(String.self, forKey: .reason)
                self.lastActionTaken = try container.decodeIfPresent(String.self, forKey: .lastActionTaken)
                self.scope = try container.decodeIfPresent(Scope.self, forKey: .scope)
                self.subject = try container.decode(ReportSubjectUnion.self, forKey: .subject)
                self.status = try container.decode(ReportStatus.self, forKey: .status)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.updatedAt = try container.decodeDate(forKey: .updatedAt)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.sourceDID, forKey: .sourceDID)
                try container.encode(self.id, forKey: .id)
                try container.encode(self.isRead, forKey: .isRead)
                try container.encode(self.reasonType, forKey: .reasonType)
                try container.encodeIfPresent(self.reason, forKey: .reason)
                try container.encodeIfPresent(self.lastActionTaken, forKey: .lastActionTaken)
                try container.encodeIfPresent(self.scope, forKey: .scope)
                try container.encode(self.subject, forKey: .subject)
                try container.encode(self.status, forKey: .status)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encodeDate(self.updatedAt, forKey: .updatedAt)
            }

            enum CodingKeys: String, CodingKey {
                case sourceDID = "src"
                case id
                case isRead
                case reasonType
                case reason
                case lastActionTaken
                case scope
                case subject
                case status
                case createdAt
                case updatedAt
            }
        }

        /// The filter for the report activity.
        public enum Filter: String, Sendable, Codable {

            /// All reports.
            case all

            /// Reports awaiting resolution.
            case pending

            /// Reports that have been resolved.
            case resolved

            /// Reports updated after the reports section was last seen.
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

    /// An output model for listing moderation reports submitted by the account.
    ///
    /// - Note: According to the AT Protocol specifications: "List moderation reports submitted by
    /// the authenticated account to this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.listReports`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/listReports.json
    public struct ListReportsOutput: Sendable, Codable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of moderation reports.
        public let reports: [ListReports.ReportView]
    }
}
