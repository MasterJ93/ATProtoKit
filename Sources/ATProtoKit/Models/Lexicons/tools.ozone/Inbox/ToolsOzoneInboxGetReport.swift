//
//  ToolsOzoneInboxGetReport.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// A definition model for getting a moderation report submitted by the account.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a moderation report submitted by
    /// the authenticated account to this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getReport`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getReport.json
    public struct GetReport: Sendable, Codable {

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
            /// used by Ozone's report detail page."
            public let id: Int

            /// The reason type of the report.
            ///
            /// - Note: According to the AT Protocol specifications: "The exact fully-qualified
            /// reason NSID submitted with and stored on the report."
            public let reasonType: String

            /// The reason for the report. Optional.
            public let reason: String?

            /// The subject of the report.
            public let subject: ReportSubjectUnion

            /// The raw record of the subject. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Raw record JSON for the
            /// subject, when the subject is a record and the record is available."
            public let record: UnknownType?

            /// The current status of the reported account. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Current status of the reported
            /// account or record owner, independent of the report's resolution."
            public let accountStatus: AccountStatus?

            /// The current status of the reported record. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Current status of a reported
            /// record, when known."
            public let subjectStatus: RecordStatus?

            /// The status of the report.
            public let status: ReportStatus

            /// The date and time the report was created.
            public let createdAt: Date

            /// The date and time the report was last updated.
            public let updatedAt: Date

            public init(sourceDID: String, id: Int, reasonType: String, reason: String? = nil,
                        subject: ReportSubjectUnion, record: UnknownType? = nil, accountStatus: AccountStatus? = nil,
                        subjectStatus: RecordStatus? = nil, status: ReportStatus, createdAt: Date, updatedAt: Date) {
                self.sourceDID = sourceDID
                self.id = id
                self.reasonType = reasonType
                self.reason = reason
                self.subject = subject
                self.record = record
                self.accountStatus = accountStatus
                self.subjectStatus = subjectStatus
                self.status = status
                self.createdAt = createdAt
                self.updatedAt = updatedAt
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.sourceDID = try container.decode(String.self, forKey: .sourceDID)
                self.id = try container.decode(Int.self, forKey: .id)
                self.reasonType = try container.decode(String.self, forKey: .reasonType)
                self.reason = try container.decodeIfPresent(String.self, forKey: .reason)
                self.subject = try container.decode(ReportSubjectUnion.self, forKey: .subject)
                self.record = try container.decodeIfPresent(UnknownType.self, forKey: .record)
                self.accountStatus = try container.decodeIfPresent(AccountStatus.self, forKey: .accountStatus)
                self.subjectStatus = try container.decodeIfPresent(RecordStatus.self, forKey: .subjectStatus)
                self.status = try container.decode(ReportStatus.self, forKey: .status)
                self.createdAt = try container.decodeDate(forKey: .createdAt)
                self.updatedAt = try container.decodeDate(forKey: .updatedAt)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.sourceDID, forKey: .sourceDID)
                try container.encode(self.id, forKey: .id)
                try container.encode(self.reasonType, forKey: .reasonType)
                try container.encodeIfPresent(self.reason, forKey: .reason)
                try container.encode(self.subject, forKey: .subject)
                try container.encodeIfPresent(self.record, forKey: .record)
                try container.encodeIfPresent(self.accountStatus, forKey: .accountStatus)
                try container.encodeIfPresent(self.subjectStatus, forKey: .subjectStatus)
                try container.encode(self.status, forKey: .status)
                try container.encodeDate(self.createdAt, forKey: .createdAt)
                try container.encodeDate(self.updatedAt, forKey: .updatedAt)
            }

            enum CodingKeys: String, CodingKey {
                case sourceDID = "src"
                case id
                case reasonType
                case reason
                case subject
                case record
                case accountStatus
                case subjectStatus
                case status
                case createdAt
                case updatedAt
            }
        }

        /// The current status of a reported account.
        public struct AccountStatus: Sendable, Codable {

            /// The current enforcement by the moderation service.
            ///
            /// - Note: According to the AT Protocol specifications: "Current enforcement by this
            /// moderation service."
            public let enforcement: Enforcement

            /// The last known hosting state of the account. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Last known account hosting
            /// state, omitted when unknown."
            public let hosting: Hosting?

            public init(enforcement: Enforcement, hosting: Hosting? = nil) {
                self.enforcement = enforcement
                self.hosting = hosting
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.enforcement = try container.decode(Enforcement.self, forKey: .enforcement)
                self.hosting = try container.decodeIfPresent(Hosting.self, forKey: .hosting)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.enforcement, forKey: .enforcement)
                try container.encodeIfPresent(self.hosting, forKey: .hosting)
            }

            enum CodingKeys: CodingKey {
                case enforcement
                case hosting
            }

            // Enums
            /// The enforcement on a reported account.
            public enum Enforcement: Sendable, Codable, ATLexiconKnownValue {

                /// No enforcement is in place.
                case none

                /// The account has been suspended.
                case suspended

                /// The account has been taken down.
                case takendown

                /// An unknown value that the object may contain.
                case unknown(String)

                public var rawValue: String {
                    switch self {
                        case .none:
                            return "none"
                        case .suspended:
                            return "suspended"
                        case .takendown:
                            return "takendown"
                        case .unknown(let value):
                            return value
                    }
                }

                public init(rawValue: String) {
                    switch rawValue {
                        case "none":
                            self = .none
                        case "suspended":
                            self = .suspended
                        case "takendown":
                            self = .takendown
                        default:
                            self = .unknown(rawValue)
                    }
                }
            }

            /// The hosting state of a reported account.
            public enum Hosting: Sendable, Codable, ATLexiconKnownValue {

                /// The account is active.
                case active

                /// The account has been deleted.
                case deleted

                /// The account has been deactivated.
                case deactivated

                /// The account has been suspended.
                case suspended

                /// The account has been taken down.
                case takendown

                /// An unknown value that the object may contain.
                case unknown(String)

                public var rawValue: String {
                    switch self {
                        case .active:
                            return "active"
                        case .deleted:
                            return "deleted"
                        case .deactivated:
                            return "deactivated"
                        case .suspended:
                            return "suspended"
                        case .takendown:
                            return "takendown"
                        case .unknown(let value):
                            return value
                    }
                }

                public init(rawValue: String) {
                    switch rawValue {
                        case "active":
                            self = .active
                        case "deleted":
                            self = .deleted
                        case "deactivated":
                            self = .deactivated
                        case "suspended":
                            self = .suspended
                        case "takendown":
                            self = .takendown
                        default:
                            self = .unknown(rawValue)
                    }
                }
            }
        }

        /// The current status of a reported record.
        public struct RecordStatus: Sendable, Codable {

            /// Indicates whether the moderation service has taken down the record.
            ///
            /// - Note: According to the AT Protocol specifications: "Whether this moderation
            /// service has taken down the record."
            public let isTakendown: Bool

            /// Indicates whether the record has been deleted by its repository. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Whether the record has been
            /// deleted by its repository, omitted when unknown."
            public let isDeleted: Bool?

            public init(isTakendown: Bool, isDeleted: Bool? = nil) {
                self.isTakendown = isTakendown
                self.isDeleted = isDeleted
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.isTakendown = try container.decode(Bool.self, forKey: .isTakendown)
                self.isDeleted = try container.decodeIfPresent(Bool.self, forKey: .isDeleted)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.isTakendown, forKey: .isTakendown)
                try container.encodeIfPresent(self.isDeleted, forKey: .isDeleted)
            }

            enum CodingKeys: String, CodingKey {
                case isTakendown = "takendown"
                case isDeleted = "deleted"
            }
        }

        /// The resolution of a moderation report.
        public struct ResolutionView: Sendable, Codable {

            /// The outcome of the report.
            public let outcome: Outcome

            /// The public action associated with the resolution. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "Public action associated with
            /// this report's resolution. See the public action vocabulary table."
            public let actionTaken: String?

            /// The scope of the action. Optional.
            public let scope: Scope?

            /// The date and time the report was resolved.
            public let resolvedAt: Date

            public init(outcome: Outcome, actionTaken: String? = nil, scope: Scope? = nil, resolvedAt: Date) {
                self.outcome = outcome
                self.actionTaken = actionTaken
                self.scope = scope
                self.resolvedAt = resolvedAt
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.outcome = try container.decode(Outcome.self, forKey: .outcome)
                self.actionTaken = try container.decodeIfPresent(String.self, forKey: .actionTaken)
                self.scope = try container.decodeIfPresent(Scope.self, forKey: .scope)
                self.resolvedAt = try container.decodeDate(forKey: .resolvedAt)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.outcome, forKey: .outcome)
                try container.encodeIfPresent(self.actionTaken, forKey: .actionTaken)
                try container.encodeIfPresent(self.scope, forKey: .scope)
                try container.encodeDate(self.resolvedAt, forKey: .resolvedAt)
            }

            enum CodingKeys: CodingKey {
                case outcome
                case actionTaken
                case scope
                case resolvedAt
            }

            // Enums
            /// The outcome of a moderation report.
            public enum Outcome: Sendable, Codable, ATLexiconKnownValue {

                /// An action was taken.
                case actionTaken

                /// No action was taken.
                case noAction

                /// The report was resolved in another way.
                case other

                /// An unknown value that the object may contain.
                case unknown(String)

                public var rawValue: String {
                    switch self {
                        case .actionTaken:
                            return "actionTaken"
                        case .noAction:
                            return "noAction"
                        case .other:
                            return "other"
                        case .unknown(let value):
                            return value
                    }
                }

                public init(rawValue: String) {
                    switch rawValue {
                        case "actionTaken":
                            self = .actionTaken
                        case "noAction":
                            self = .noAction
                        case "other":
                            self = .other
                        default:
                            self = .unknown(rawValue)
                    }
                }
            }
        }
    }

    /// An output model for getting a moderation report submitted by the account.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a moderation report submitted by
    /// the authenticated account to this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getReport`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getReport.json
    public struct GetReportOutput: Sendable, Codable {

        /// The moderation report.
        public let report: GetReport.ReportView

        /// The resolution of the report. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Present only when the report
        /// is resolved."
        public let resolution: GetReport.ResolutionView?
    }
}
