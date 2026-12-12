//
//  ToolsOzoneInboxDefs.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// The scope of a moderation enforcement or action.
    public enum Scope: Sendable, Codable, ATLexiconKnownValue {

        /// The enforcement applies across the network.
        case network

        /// The enforcement applies to the app.
        case app

        /// The enforcement only applies labels.
        case labelOnly

        /// An unknown value that the object may contain.
        case unknown(String)

        public var rawValue: String {
            switch self {
                case .network:
                    return "network"
                case .app:
                    return "app"
                case .labelOnly:
                    return "labelOnly"
                case .unknown(let value):
                    return value
            }
        }

        public init(rawValue: String) {
            switch rawValue {
                case "network":
                    self = .network
                case "app":
                    self = .app
                case "labelOnly":
                    self = .labelOnly
                default:
                    self = .unknown(rawValue)
            }
        }
    }

    /// The standing of an account with a moderation service.
    public enum Standing: Sendable, Codable, ATLexiconKnownValue {

        /// The account is in good standing.
        case good

        /// The account has received a warning.
        case warning

        /// The account is at risk.
        case atRisk

        /// An unknown value that the object may contain.
        case unknown(String)

        public var rawValue: String {
            switch self {
                case .good:
                    return "good"
                case .warning:
                    return "warning"
                case .atRisk:
                    return "atRisk"
                case .unknown(let value):
                    return value
            }
        }

        public init(rawValue: String) {
            switch rawValue {
                case "good":
                    self = .good
                case "warning":
                    self = .warning
                case "atRisk":
                    self = .atRisk
                default:
                    self = .unknown(rawValue)
            }
        }
    }

    /// A section of the moderation inbox.
    public enum Section: Sendable, Codable, ATLexiconKnownValue {

        /// The section for reports submitted by the account.
        case reports

        /// The section for subjects with moderation actions.
        case subjects

        /// The section for the account's status.
        case accountStatus

        /// An unknown value that the object may contain.
        case unknown(String)

        public var rawValue: String {
            switch self {
                case .reports:
                    return "reports"
                case .subjects:
                    return "subjects"
                case .accountStatus:
                    return "accountStatus"
                case .unknown(let value):
                    return value
            }
        }

        public init(rawValue: String) {
            switch rawValue {
                case "reports":
                    self = .reports
                case "subjects":
                    self = .subjects
                case "accountStatus":
                    self = .accountStatus
                default:
                    self = .unknown(rawValue)
            }
        }
    }

    /// The outcome of a resolved appeal.
    public enum AppealOutcome: Sendable, Codable, ATLexiconKnownValue {

        /// The appeal was approved.
        case approved

        /// The appeal was denied.
        case denied

        /// An unknown value that the object may contain.
        case unknown(String)

        public var rawValue: String {
            switch self {
                case .approved:
                    return "approved"
                case .denied:
                    return "denied"
                case .unknown(let value):
                    return value
            }
        }

        public init(rawValue: String) {
            switch rawValue {
                case "approved":
                    self = .approved
                case "denied":
                    self = .denied
                default:
                    self = .unknown(rawValue)
            }
        }
    }

    /// The status of a report submitted by the account.
    public enum ReportStatus: Sendable, Codable, ATLexiconKnownValue {

        /// The report is awaiting resolution.
        case pending

        /// The report has been resolved.
        case resolved

        /// An unknown value that the object may contain.
        case unknown(String)

        public var rawValue: String {
            switch self {
                case .pending:
                    return "pending"
                case .resolved:
                    return "resolved"
                case .unknown(let value):
                    return value
            }
        }

        public init(rawValue: String) {
            switch rawValue {
                case "pending":
                    self = .pending
                case "resolved":
                    self = .resolved
                default:
                    self = .unknown(rawValue)
            }
        }
    }

    /// An action the account can take on a subject.
    public enum AvailableAction: Sendable, Codable, ATLexiconKnownValue {

        /// The account can appeal the moderation actions on the subject.
        case appeal

        /// An unknown value that the object may contain.
        case unknown(String)

        public var rawValue: String {
            switch self {
                case .appeal:
                    return "appeal"
                case .unknown(let value):
                    return value
            }
        }

        public init(rawValue: String) {
            switch rawValue {
                case "appeal":
                    self = .appeal
                default:
                    self = .unknown(rawValue)
            }
        }
    }

    /// A definition model for a subject that has moderation actions against it.
    ///
    /// - Note: According to the AT Protocol specifications: "A subject belonging to the viewer that
    /// has moderation actions against it."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct SubjectViewDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the moderation service.
        ///
        /// - Note: According to the AT Protocol specifications: "DID of the moderation service that
        /// took the actions."
        public let sourceDID: String

        /// The subject that has moderation actions against it.
        public let subject: SubjectUnion

        /// The current enforcement state of the subject.
        public let enforcement: EnforcementViewDefinition

        /// The state of the account's appeal against the actions on the subject. Optional.
        public let appeal: AppealViewDefinition?

        /// An array of actions the account can take on the subject. Optional.
        public let availableActions: [AvailableAction]?

        /// The latest moderation action taken against the subject. Optional.
        public let latestAction: ActionViewDefinition?

        /// The number of moderation actions taken against the subject. Optional.
        public let actionCount: Int?

        /// The date and time the subject view was created.
        public let createdAt: Date

        /// The date and time the subject view was last updated.
        public let updatedAt: Date

        /// Indicates whether the account has read the subject's latest activity.
        public let isRead: Bool

        public init(sourceDID: String, subject: SubjectUnion, enforcement: EnforcementViewDefinition,
                    appeal: AppealViewDefinition? = nil, availableActions: [AvailableAction]? = nil,
                    latestAction: ActionViewDefinition? = nil, actionCount: Int? = nil, createdAt: Date,
                    updatedAt: Date, isRead: Bool) {
            self.sourceDID = sourceDID
            self.subject = subject
            self.enforcement = enforcement
            self.appeal = appeal
            self.availableActions = availableActions
            self.latestAction = latestAction
            self.actionCount = actionCount
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.isRead = isRead
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.sourceDID = try container.decode(String.self, forKey: .sourceDID)
            self.subject = try container.decode(SubjectUnion.self, forKey: .subject)
            self.enforcement = try container.decode(EnforcementViewDefinition.self, forKey: .enforcement)
            self.appeal = try container.decodeIfPresent(AppealViewDefinition.self, forKey: .appeal)
            self.availableActions = try container.decodeIfPresent([AvailableAction].self, forKey: .availableActions)
            self.latestAction = try container.decodeIfPresent(ActionViewDefinition.self, forKey: .latestAction)
            self.actionCount = try container.decodeIfPresent(Int.self, forKey: .actionCount)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.updatedAt = try container.decodeDate(forKey: .updatedAt)
            self.isRead = try container.decode(Bool.self, forKey: .isRead)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.sourceDID, forKey: .sourceDID)
            try container.encode(self.subject, forKey: .subject)
            try container.encode(self.enforcement, forKey: .enforcement)
            try container.encodeIfPresent(self.appeal, forKey: .appeal)
            try container.encodeIfPresent(self.availableActions, forKey: .availableActions)
            try container.encodeIfPresent(self.latestAction, forKey: .latestAction)
            try container.encodeIfPresent(self.actionCount, forKey: .actionCount)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
            try container.encodeDate(self.updatedAt, forKey: .updatedAt)
            try container.encode(self.isRead, forKey: .isRead)
        }

        enum CodingKeys: String, CodingKey {
            case sourceDID = "src"
            case subject
            case enforcement
            case appeal
            case availableActions
            case latestAction
            case actionCount
            case createdAt
            case updatedAt
            case isRead
        }
    }

    /// A definition model for the current enforcement state of a subject.
    ///
    /// - Note: According to the AT Protocol specifications: "The current enforcement state of
    /// a subject."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct EnforcementViewDefinition: Sendable, Codable {

        /// The enforcement state of the subject.
        public let state: State

        /// The scope of the enforcement. Optional.
        public let scope: Scope?

        /// The date and time the enforcement expires. Optional.
        public let expiresAt: Date?

        /// An array of active label values on the subject. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Active label values on the
        /// subject, excluding negated and expired labels."
        public let labels: [String]?

        public init(state: State, scope: Scope? = nil, expiresAt: Date? = nil, labels: [String]? = nil) {
            self.state = state
            self.scope = scope
            self.expiresAt = expiresAt
            self.labels = labels
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.state = try container.decode(State.self, forKey: .state)
            self.scope = try container.decodeIfPresent(Scope.self, forKey: .scope)
            self.expiresAt = try container.decodeDateIfPresent(forKey: .expiresAt)
            self.labels = try container.decodeIfPresent([String].self, forKey: .labels)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.state, forKey: .state)
            try container.encodeIfPresent(self.scope, forKey: .scope)
            try container.encodeDateIfPresent(self.expiresAt, forKey: .expiresAt)
            try container.encodeIfPresent(self.labels, forKey: .labels)
        }

        enum CodingKeys: CodingKey {
            case state
            case scope
            case expiresAt
            case labels
        }

        // Enums
        /// The enforcement state of a subject.
        public enum State: Sendable, Codable, ATLexiconKnownValue {

            /// No enforcement is in place.
            case none

            /// The subject has been labeled.
            case labeled

            /// The subject has been removed.
            case removed

            /// The subject has been suspended.
            case suspended

            /// The subject has been taken down.
            case takendown

            /// An unknown value that the object may contain.
            case unknown(String)

            public var rawValue: String {
                switch self {
                    case .none:
                        return "none"
                    case .labeled:
                        return "labeled"
                    case .removed:
                        return "removed"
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
                    case "labeled":
                        self = .labeled
                    case "removed":
                        self = .removed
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

    /// A definition model for the state of an appeal against the actions on a subject.
    ///
    /// - Note: According to the AT Protocol specifications: "The state of the viewer's appeal
    /// against the actions on a subject."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct AppealViewDefinition: Sendable, Codable {

        /// The state of the appeal.
        public let state: State

        /// The date and time the appeal was filed. Optional.
        public let appealedAt: Date?

        /// The date and time the appeal was resolved. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "When the appeal's report
        /// was closed."
        public let resolvedAt: Date?

        /// The decision on a resolved appeal. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Decision on a resolved appeal."
        public let outcome: AppealOutcome?

        /// The action that was appealed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The action linked when the appeal
        /// was filed, when known."
        public let appealedAction: AppealedAction?

        /// The corrective action linked to an approved appeal. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The corrective action linked to an
        /// approved appeal, when known."
        public let resolutionAction: ResolutionAction?

        /// The date and time until which the subject can be appealed. Optional.
        public let appealableUntil: Date?

        public init(state: State, appealedAt: Date? = nil, resolvedAt: Date? = nil, outcome: AppealOutcome? = nil,
                    appealedAction: AppealedAction? = nil, resolutionAction: ResolutionAction? = nil,
                    appealableUntil: Date? = nil) {
            self.state = state
            self.appealedAt = appealedAt
            self.resolvedAt = resolvedAt
            self.outcome = outcome
            self.appealedAction = appealedAction
            self.resolutionAction = resolutionAction
            self.appealableUntil = appealableUntil
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.state = try container.decode(State.self, forKey: .state)
            self.appealedAt = try container.decodeDateIfPresent(forKey: .appealedAt)
            self.resolvedAt = try container.decodeDateIfPresent(forKey: .resolvedAt)
            self.outcome = try container.decodeIfPresent(AppealOutcome.self, forKey: .outcome)
            self.appealedAction = try container.decodeIfPresent(AppealedAction.self, forKey: .appealedAction)
            self.resolutionAction = try container.decodeIfPresent(ResolutionAction.self, forKey: .resolutionAction)
            self.appealableUntil = try container.decodeDateIfPresent(forKey: .appealableUntil)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.state, forKey: .state)
            try container.encodeDateIfPresent(self.appealedAt, forKey: .appealedAt)
            try container.encodeDateIfPresent(self.resolvedAt, forKey: .resolvedAt)
            try container.encodeIfPresent(self.outcome, forKey: .outcome)
            try container.encodeIfPresent(self.appealedAction, forKey: .appealedAction)
            try container.encodeIfPresent(self.resolutionAction, forKey: .resolutionAction)
            try container.encodeDateIfPresent(self.appealableUntil, forKey: .appealableUntil)
        }

        enum CodingKeys: CodingKey {
            case state
            case appealedAt
            case resolvedAt
            case outcome
            case appealedAction
            case resolutionAction
            case appealableUntil
        }

        // Enums
        /// The state of an appeal.
        public enum State: Sendable, Codable, ATLexiconKnownValue {

            /// No appeal has been filed.
            case none

            /// The appeal is awaiting a decision.
            case pending

            /// The appeal has been resolved.
            case resolved

            /// The appeal has been superseded.
            case superseded

            /// The appeal has expired.
            case expired

            /// An unknown value that the object may contain.
            case unknown(String)

            public var rawValue: String {
                switch self {
                    case .none:
                        return "none"
                    case .pending:
                        return "pending"
                    case .resolved:
                        return "resolved"
                    case .superseded:
                        return "superseded"
                    case .expired:
                        return "expired"
                    case .unknown(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "none":
                        self = .none
                    case "pending":
                        self = .pending
                    case "resolved":
                        self = .resolved
                    case "superseded":
                        self = .superseded
                    case "expired":
                        self = .expired
                    default:
                        self = .unknown(rawValue)
                }
            }
        }

        /// The action that was appealed.
        public enum AppealedAction: Sendable, Codable, ATLexiconKnownValue {

            /// A takedown was appealed.
            case takedown

            /// A label was appealed.
            case label

            /// An unknown value that the object may contain.
            case unknown(String)

            public var rawValue: String {
                switch self {
                    case .takedown:
                        return "takedown"
                    case .label:
                        return "label"
                    case .unknown(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "takedown":
                        self = .takedown
                    case "label":
                        self = .label
                    default:
                        self = .unknown(rawValue)
                }
            }
        }

        /// The corrective action linked to an approved appeal.
        public enum ResolutionAction: Sendable, Codable, ATLexiconKnownValue {

            /// The takedown was reversed.
            case takedownReversed

            /// The label was removed.
            case labelRemoved

            /// An unknown value that the object may contain.
            case unknown(String)

            public var rawValue: String {
                switch self {
                    case .takedownReversed:
                        return "takedownReversed"
                    case .labelRemoved:
                        return "labelRemoved"
                    case .unknown(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "takedownReversed":
                        self = .takedownReversed
                    case "labelRemoved":
                        self = .labelRemoved
                    default:
                        self = .unknown(rawValue)
                }
            }
        }
    }

    /// A definition model for a single moderation action taken against a subject.
    ///
    /// - Note: According to the AT Protocol specifications: "A single moderation action taken
    /// against a subject."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct ActionViewDefinition: Sendable, Codable {

        /// The ID of the action.
        ///
        /// - Note: According to the AT Protocol specifications: "Action ID (moderation event ID)."
        public let id: Int

        /// The type of the action.
        ///
        /// - Note: According to the AT Protocol specifications: "Public action type."
        public let type: String

        /// The scope of the action. Optional.
        public let scope: Scope?

        /// The date and time the action was taken.
        public let createdAt: Date

        /// The date and time the action was reversed. Optional.
        public let reversedAt: Date?

        /// The date and time the action expires. Optional.
        public let expiresAt: Date?

        /// An array of label values. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Label values, for
        /// labelApplied/labelRemoved."
        public let labels: [String]?

        /// An array of policies. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Policies applied by a
        /// takedown action."
        public let policies: [PolicyViewDefinition]?

        public init(id: Int, type: String, scope: Scope? = nil, createdAt: Date, reversedAt: Date? = nil,
                    expiresAt: Date? = nil, labels: [String]? = nil, policies: [PolicyViewDefinition]? = nil) {
            self.id = id
            self.type = type
            self.scope = scope
            self.createdAt = createdAt
            self.reversedAt = reversedAt
            self.expiresAt = expiresAt
            self.labels = labels
            self.policies = policies
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.id = try container.decode(Int.self, forKey: .id)
            self.type = try container.decode(String.self, forKey: .type)
            self.scope = try container.decodeIfPresent(Scope.self, forKey: .scope)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.reversedAt = try container.decodeDateIfPresent(forKey: .reversedAt)
            self.expiresAt = try container.decodeDateIfPresent(forKey: .expiresAt)
            self.labels = try container.decodeIfPresent([String].self, forKey: .labels)
            self.policies = try container.decodeIfPresent([PolicyViewDefinition].self, forKey: .policies)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.id, forKey: .id)
            try container.encode(self.type, forKey: .type)
            try container.encodeIfPresent(self.scope, forKey: .scope)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
            try container.encodeDateIfPresent(self.reversedAt, forKey: .reversedAt)
            try container.encodeDateIfPresent(self.expiresAt, forKey: .expiresAt)
            try container.encodeIfPresent(self.labels, forKey: .labels)
            try container.encodeIfPresent(self.policies, forKey: .policies)
        }

        enum CodingKeys: CodingKey {
            case id
            case type
            case scope
            case createdAt
            case reversedAt
            case expiresAt
            case labels
            case policies
        }
    }

    /// A definition model for a policy applied by a moderation action.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct PolicyViewDefinition: Sendable, Codable {

        /// The key of the policy.
        public let key: String

        /// The display name of the policy.
        public let displayName: String

        /// The link to the policy.
        public let link: URL

        public init(key: String, displayName: String, link: URL) {
            self.key = key
            self.displayName = displayName
            self.link = link
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.key = try container.decode(String.self, forKey: .key)
            self.displayName = try container.decode(String.self, forKey: .displayName)
            self.link = try container.decode(URL.self, forKey: .link)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.key, forKey: .key)
            try container.encode(self.displayName, forKey: .displayName)
            try container.encode(self.link, forKey: .link)
        }

        enum CodingKeys: CodingKey {
            case key
            case displayName
            case link
        }
    }

    /// A definition model for a subject with its action history and a report summary.
    ///
    /// - Note: According to the AT Protocol specifications: "A subject with a page of its action
    /// history and an aggregate report summary. Follow cursor to retrieve older actions;
    /// enforcement and appeal describe the current subject state on every page."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct SubjectViewDetailDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the moderation service.
        public let sourceDID: String

        /// Indicates whether the account has read the subject's latest activity.
        public let isRead: Bool

        /// The subject that has moderation actions against it.
        public let subject: SubjectUnion

        /// The raw record of the subject. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Raw record JSON for the subject,
        /// when the subject is a record and the record is available."
        public let record: UnknownType?

        /// The current profile information for an account subject. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Best-effort current profile
        /// information for an account subject."
        public let account: AccountPreviewDefinition?

        /// The current enforcement state of the subject.
        public let enforcement: EnforcementViewDefinition

        /// The state of the account's appeal against the actions on the subject. Optional.
        public let appeal: AppealViewDefinition?

        /// An array of actions the account can take on the subject. Optional.
        public let availableActions: [AvailableAction]?

        /// An array of moderation actions taken against the subject.
        ///
        /// - Note: According to the AT Protocol specifications: "A page of action history, most
        /// recent first. Reversal timestamps include changes outside this page."
        public let actions: [ActionViewDefinition]

        /// The mark used to indicate the starting point for the next page of action
        /// history. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Cursor for the next page of action
        /// history. Omitted when no older actions remain."
        public let cursor: String?

        /// A summary of the reports filed against the subject. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Omitted when the subject has never
        /// been reported, e.g. proactive enforcement."
        public let reports: ReportsSummaryDefinition?

        /// The date and time the subject view was created.
        public let createdAt: Date

        /// The date and time the subject view was last updated.
        public let updatedAt: Date

        public init(sourceDID: String, isRead: Bool, subject: SubjectUnion, record: UnknownType? = nil,
                    account: AccountPreviewDefinition? = nil, enforcement: EnforcementViewDefinition,
                    appeal: AppealViewDefinition? = nil, availableActions: [AvailableAction]? = nil,
                    actions: [ActionViewDefinition], cursor: String? = nil, reports: ReportsSummaryDefinition? = nil,
                    createdAt: Date, updatedAt: Date) {
            self.sourceDID = sourceDID
            self.isRead = isRead
            self.subject = subject
            self.record = record
            self.account = account
            self.enforcement = enforcement
            self.appeal = appeal
            self.availableActions = availableActions
            self.actions = actions
            self.cursor = cursor
            self.reports = reports
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.sourceDID = try container.decode(String.self, forKey: .sourceDID)
            self.isRead = try container.decode(Bool.self, forKey: .isRead)
            self.subject = try container.decode(SubjectUnion.self, forKey: .subject)
            self.record = try container.decodeIfPresent(UnknownType.self, forKey: .record)
            self.account = try container.decodeIfPresent(AccountPreviewDefinition.self, forKey: .account)
            self.enforcement = try container.decode(EnforcementViewDefinition.self, forKey: .enforcement)
            self.appeal = try container.decodeIfPresent(AppealViewDefinition.self, forKey: .appeal)
            self.availableActions = try container.decodeIfPresent([AvailableAction].self, forKey: .availableActions)
            self.actions = try container.decode([ActionViewDefinition].self, forKey: .actions)
            self.cursor = try container.decodeIfPresent(String.self, forKey: .cursor)
            self.reports = try container.decodeIfPresent(ReportsSummaryDefinition.self, forKey: .reports)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.updatedAt = try container.decodeDate(forKey: .updatedAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.sourceDID, forKey: .sourceDID)
            try container.encode(self.isRead, forKey: .isRead)
            try container.encode(self.subject, forKey: .subject)
            try container.encodeIfPresent(self.record, forKey: .record)
            try container.encodeIfPresent(self.account, forKey: .account)
            try container.encode(self.enforcement, forKey: .enforcement)
            try container.encodeIfPresent(self.appeal, forKey: .appeal)
            try container.encodeIfPresent(self.availableActions, forKey: .availableActions)
            try container.encode(self.actions, forKey: .actions)
            try container.encodeIfPresent(self.cursor, forKey: .cursor)
            try container.encodeIfPresent(self.reports, forKey: .reports)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
            try container.encodeDate(self.updatedAt, forKey: .updatedAt)
        }

        enum CodingKeys: String, CodingKey {
            case sourceDID = "src"
            case isRead
            case subject
            case record
            case account
            case enforcement
            case appeal
            case availableActions
            case actions
            case cursor
            case reports
            case createdAt
            case updatedAt
        }
    }

    /// A definition model for the current information of an account.
    ///
    /// - Note: According to the AT Protocol specifications: "Current account information, when
    /// available; this is not a snapshot of the account at the time of the action."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct AccountPreviewDefinition: Sendable, Codable {

        /// The handle of the account. Optional.
        public let handle: String?

        /// The raw profile record of the account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Raw app.bsky.actor.profile record,
        /// when available."
        public let profile: UnknownType?

        public init(handle: String? = nil, profile: UnknownType? = nil) {
            self.handle = handle
            self.profile = profile
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.handle = try container.decodeIfPresent(String.self, forKey: .handle)
            self.profile = try container.decodeIfPresent(UnknownType.self, forKey: .profile)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.handle, forKey: .handle)
            try container.encodeIfPresent(self.profile, forKey: .profile)
        }

        enum CodingKeys: CodingKey {
            case handle
            case profile
        }
    }

    /// A definition model for a summary of the reports filed against a subject.
    ///
    /// - Note: According to the AT Protocol specifications: "Aggregate view of reports filed
    /// against this subject. Deliberately carries no report IDs, no count, and no reporter
    /// identities."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct ReportsSummaryDefinition: Sendable, Codable {

        /// An array of the reason types reported.
        ///
        /// - Note: According to the AT Protocol specifications: "Distinct reason types reported,
        /// deduplicated and unordered. Excludes reasonAppeal."
        public let reasonTypes: [String]

        /// The day of the earliest report.
        ///
        /// - Note: According to the AT Protocol specifications: "Day of the earliest report,
        /// truncated to midnight UTC. Render as a date; the time component is not meaningful."
        public let firstReportedOn: Date

        /// The day of the most recent report.
        ///
        /// - Note: According to the AT Protocol specifications: "Day of the most recent report,
        /// truncated to midnight UTC. Render as a date; the time component is not meaningful."
        public let lastReportedOn: Date

        public init(reasonTypes: [String], firstReportedOn: Date, lastReportedOn: Date) {
            self.reasonTypes = reasonTypes
            self.firstReportedOn = firstReportedOn
            self.lastReportedOn = lastReportedOn
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.reasonTypes = try container.decode([String].self, forKey: .reasonTypes)
            self.firstReportedOn = try container.decodeDate(forKey: .firstReportedOn)
            self.lastReportedOn = try container.decodeDate(forKey: .lastReportedOn)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.reasonTypes, forKey: .reasonTypes)
            try container.encodeDate(self.firstReportedOn, forKey: .firstReportedOn)
            try container.encodeDate(self.lastReportedOn, forKey: .lastReportedOn)
        }

        enum CodingKeys: CodingKey {
            case reasonTypes
            case firstReportedOn
            case lastReportedOn
        }
    }

    /// A definition model for a moderation inbox notification.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct NotificationDefinition: Sendable, Codable {

        /// The ID of the notification.
        public let id: Int

        /// The reason for the notification.
        public let reason: Reason

        /// The target of the notification.
        public let target: NotificationTargetUnion

        /// Indicates whether the notification has been read.
        public let isRead: Bool

        /// The date and time the notification was created.
        public let createdAt: Date

        public init(id: Int, reason: Reason, target: NotificationTargetUnion, isRead: Bool, createdAt: Date) {
            self.id = id
            self.reason = reason
            self.target = target
            self.isRead = isRead
            self.createdAt = createdAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.id = try container.decode(Int.self, forKey: .id)
            self.reason = try container.decode(Reason.self, forKey: .reason)
            self.target = try container.decode(NotificationTargetUnion.self, forKey: .target)
            self.isRead = try container.decode(Bool.self, forKey: .isRead)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.id, forKey: .id)
            try container.encode(self.reason, forKey: .reason)
            try container.encode(self.target, forKey: .target)
            try container.encode(self.isRead, forKey: .isRead)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
        }

        enum CodingKeys: CodingKey {
            case id
            case reason
            case target
            case isRead
            case createdAt
        }

        // Enums
        /// The reason for a moderation inbox notification.
        public enum Reason: Sendable, Codable, ATLexiconKnownValue {

            /// A report submitted by the account was resolved.
            case reportResolved

            /// A report submitted by the account was reopened.
            case reportReopened

            /// A moderation action was taken.
            case actionTaken

            /// A moderation action was reversed.
            case actionReversed

            /// An appeal was resolved.
            case appealResolved

            /// The account's standing changed.
            case standingChanged

            /// An unknown value that the object may contain.
            case unknown(String)

            public var rawValue: String {
                switch self {
                    case .reportResolved:
                        return "reportResolved"
                    case .reportReopened:
                        return "reportReopened"
                    case .actionTaken:
                        return "actionTaken"
                    case .actionReversed:
                        return "actionReversed"
                    case .appealResolved:
                        return "appealResolved"
                    case .standingChanged:
                        return "standingChanged"
                    case .unknown(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "reportResolved":
                        self = .reportResolved
                    case "reportReopened":
                        self = .reportReopened
                    case "actionTaken":
                        self = .actionTaken
                    case "actionReversed":
                        self = .actionReversed
                    case "appealResolved":
                        self = .appealResolved
                    case "standingChanged":
                        self = .standingChanged
                    default:
                        self = .unknown(rawValue)
                }
            }
        }
    }

    /// A definition model for push notification preferences by moderation notification category.
    ///
    /// - Note: According to the AT Protocol specifications: "Push notification preferences by
    /// moderation notification category. These preferences do not hide in-app inbox activity. Each
    /// category defaults to enabled."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct NotificationPreferencesDefinition: Sendable, Codable {

        /// Indicates whether to notify about the outcomes of reports filed by the account.
        ///
        /// - Note: According to the AT Protocol specifications: "Notify about outcomes of reports
        /// filed by the account (reportResolved and reportReopened)."
        public let reports: Bool

        /// Indicates whether to notify about moderation actions against the account or its content.
        ///
        /// - Note: According to the AT Protocol specifications: "Notify about moderation actions
        /// against the account or its content, action reversals, appeal outcomes, and standing
        /// changes. Label application and removal are controlled by labels."
        public let account: Bool

        /// Indicates whether to notify when labels are applied to or removed from the account or
        /// its content.
        ///
        /// - Note: According to the AT Protocol specifications: "Notify when labels are applied to
        /// or removed from the account or its content (labelApplied and labelRemoved actions)."
        public let labels: Bool

        public init(reports: Bool, account: Bool, labels: Bool) {
            self.reports = reports
            self.account = account
            self.labels = labels
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.reports = try container.decode(Bool.self, forKey: .reports)
            self.account = try container.decode(Bool.self, forKey: .account)
            self.labels = try container.decode(Bool.self, forKey: .labels)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.reports, forKey: .reports)
            try container.encode(self.account, forKey: .account)
            try container.encode(self.labels, forKey: .labels)
        }

        enum CodingKeys: CodingKey {
            case reports
            case account
            case labels
        }
    }

    /// A definition model for a reference to a report.
    ///
    /// - Note: According to the AT Protocol specifications: "Reference to a report by its report
    /// table ID, as used by getReport and Ozone's report detail page."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct ReportReferenceDefinition: Sendable, Codable {

        /// The identifier of the lexicon.
        ///
        /// - Warning: The value must not change.
        public let type: String = "tools.ozone.inbox.defs#reportRef"

        /// The ID of the report.
        public let reportID: Int

        /// The subject of the report. Optional.
        public let subject: SubjectUnion?

        /// The status of the report. Optional.
        public let status: ReportStatus?

        public init(reportID: Int, subject: SubjectUnion? = nil, status: ReportStatus? = nil) {
            self.reportID = reportID
            self.subject = subject
            self.status = status
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.reportID = try container.decode(Int.self, forKey: .reportID)
            self.subject = try container.decodeIfPresent(SubjectUnion.self, forKey: .subject)
            self.status = try container.decodeIfPresent(ReportStatus.self, forKey: .status)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.type, forKey: .type)
            try container.encode(self.reportID, forKey: .reportID)
            try container.encodeIfPresent(self.subject, forKey: .subject)
            try container.encodeIfPresent(self.status, forKey: .status)
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
            case reportID = "reportId"
            case subject
            case status
        }
    }

    /// A definition model for a reference to a subject with moderation activity.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct SubjectReferenceDefinition: Sendable, Codable {

        /// The identifier of the lexicon.
        ///
        /// - Warning: The value must not change.
        public let type: String = "tools.ozone.inbox.defs#subjectRef"

        /// The outcome of the appeal. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Decision captured when an
        /// appealResolved notification was created. Omitted when the outcome is unknown."
        public let appealOutcome: AppealOutcome?

        /// The subject with moderation activity.
        public let subject: SubjectUnion

        /// The type of the moderation action. Optional.
        public let actionType: String?

        /// The ID of the moderation action. Optional.
        public let actionID: Int?

        public init(appealOutcome: AppealOutcome? = nil, subject: SubjectUnion, actionType: String? = nil,
                    actionID: Int? = nil) {
            self.appealOutcome = appealOutcome
            self.subject = subject
            self.actionType = actionType
            self.actionID = actionID
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.appealOutcome = try container.decodeIfPresent(AppealOutcome.self, forKey: .appealOutcome)
            self.subject = try container.decode(SubjectUnion.self, forKey: .subject)
            self.actionType = try container.decodeIfPresent(String.self, forKey: .actionType)
            self.actionID = try container.decodeIfPresent(Int.self, forKey: .actionID)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.type, forKey: .type)
            try container.encodeIfPresent(self.appealOutcome, forKey: .appealOutcome)
            try container.encode(self.subject, forKey: .subject)
            try container.encodeIfPresent(self.actionType, forKey: .actionType)
            try container.encodeIfPresent(self.actionID, forKey: .actionID)
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
            case appealOutcome
            case subject
            case actionType
            case actionID = "actionId"
        }
    }

    /// A definition model for a reference to the standing of an account.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/defs.json
    public struct StandingReferenceDefinition: Sendable, Codable {

        /// The identifier of the lexicon.
        ///
        /// - Warning: The value must not change.
        public let type: String = "tools.ozone.inbox.defs#standingRef"

        /// The current standing of the account.
        public let standing: Standing

        /// The previous standing of the account. Optional.
        public let previousStanding: Standing?

        public init(standing: Standing, previousStanding: Standing? = nil) {
            self.standing = standing
            self.previousStanding = previousStanding
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.standing = try container.decode(Standing.self, forKey: .standing)
            self.previousStanding = try container.decodeIfPresent(Standing.self, forKey: .previousStanding)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.type, forKey: .type)
            try container.encode(self.standing, forKey: .standing)
            try container.encodeIfPresent(self.previousStanding, forKey: .previousStanding)
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
            case standing
            case previousStanding
        }
    }

    // Unions
    /// A reference containing the list of subjects.
    public enum SubjectUnion: ATUnionProtocol {

        /// A repository reference.
        case repositoryReference(ComAtprotoLexicon.Admin.RepositoryReferenceDefinition)

        /// A strong reference.
        case strongReference(ComAtprotoLexicon.Repository.StrongReference)

        /// An unknown case.
        case unknown(String, [String: CodableValue])

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let type = try container.decodeIfPresent(String.self, forKey: .type)

            switch type {
                case "com.atproto.admin.defs#repoRef":
                    self = .repositoryReference(try ComAtprotoLexicon.Admin.RepositoryReferenceDefinition(from: decoder))
                case "com.atproto.repo.strongRef":
                    self = .strongReference(try ComAtprotoLexicon.Repository.StrongReference(from: decoder))
                default:
                    let singleValueDecodingContainer = try decoder.singleValueContainer()
                    let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                    self = .unknown(type ?? "unknown", dictionary)
            }
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .repositoryReference(let value):
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encode("com.atproto.admin.defs#repoRef", forKey: .type)
                    try value.encode(to: encoder)
                case .strongReference(let value):
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encode("com.atproto.repo.strongRef", forKey: .type)
                    try value.encode(to: encoder)
                case .unknown(_, let dictionary):
                    var singleValueContainer = encoder.singleValueContainer()
                    try singleValueContainer.encode(dictionary)
            }
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
        }
    }

    /// A reference containing the list of notification targets.
    public enum NotificationTargetUnion: ATUnionProtocol {

        /// A reference to a report.
        case reportReference(ReportReferenceDefinition)

        /// A reference to a subject.
        case subjectReference(SubjectReferenceDefinition)

        /// A reference to the standing of an account.
        case standingReference(StandingReferenceDefinition)

        /// An unknown case.
        case unknown(String, [String: CodableValue])

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let type = try container.decodeIfPresent(String.self, forKey: .type)

            switch type {
                case "tools.ozone.inbox.defs#reportRef":
                    self = .reportReference(try ReportReferenceDefinition(from: decoder))
                case "tools.ozone.inbox.defs#subjectRef":
                    self = .subjectReference(try SubjectReferenceDefinition(from: decoder))
                case "tools.ozone.inbox.defs#standingRef":
                    self = .standingReference(try StandingReferenceDefinition(from: decoder))
                default:
                    let singleValueDecodingContainer = try decoder.singleValueContainer()
                    let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                    self = .unknown(type ?? "unknown", dictionary)
            }
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .reportReference(let value):
                    try value.encode(to: encoder)
                case .subjectReference(let value):
                    try value.encode(to: encoder)
                case .standingReference(let value):
                    try value.encode(to: encoder)
                case .unknown(_, let dictionary):
                    var singleValueContainer = encoder.singleValueContainer()
                    try singleValueContainer.encode(dictionary)
            }
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
        }
    }

    /// A reference containing the list of reported subjects.
    public enum ReportSubjectUnion: ATUnionProtocol {

        /// A repository reference.
        case repositoryReference(ComAtprotoLexicon.Admin.RepositoryReferenceDefinition)

        /// A strong reference.
        case strongReference(ComAtprotoLexicon.Repository.StrongReference)

        /// A message reference.
        case messageReference(ChatBskyLexicon.Conversation.MessageReferenceDefinition)

        /// An unknown case.
        case unknown(String, [String: CodableValue])

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let type = try container.decodeIfPresent(String.self, forKey: .type)

            switch type {
                case "com.atproto.admin.defs#repoRef":
                    self = .repositoryReference(try ComAtprotoLexicon.Admin.RepositoryReferenceDefinition(from: decoder))
                case "com.atproto.repo.strongRef":
                    self = .strongReference(try ComAtprotoLexicon.Repository.StrongReference(from: decoder))
                case "chat.bsky.convo.defs#messageRef":
                    self = .messageReference(try ChatBskyLexicon.Conversation.MessageReferenceDefinition(from: decoder))
                default:
                    let singleValueDecodingContainer = try decoder.singleValueContainer()
                    let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                    self = .unknown(type ?? "unknown", dictionary)
            }
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .repositoryReference(let value):
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encode("com.atproto.admin.defs#repoRef", forKey: .type)
                    try value.encode(to: encoder)
                case .strongReference(let value):
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encode("com.atproto.repo.strongRef", forKey: .type)
                    try value.encode(to: encoder)
                case .messageReference(let value):
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encode("chat.bsky.convo.defs#messageRef", forKey: .type)
                    try value.encode(to: encoder)
                case .unknown(_, let dictionary):
                    var singleValueContainer = encoder.singleValueContainer()
                    try singleValueContainer.encode(dictionary)
            }
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
        }
    }
}
