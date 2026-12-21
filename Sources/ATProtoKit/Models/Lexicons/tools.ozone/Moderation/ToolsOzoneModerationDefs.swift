//
//  ToolsOzoneModerationDefs.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-20.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Moderation {

    /// A definition model for a moderation event view.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct ModerationEventViewDefinition: Sendable, Codable {

        /// The ID of the moderator's event view.
        public let id: Int

        /// The type of the moderator's event view.
        public let event: EventUnion

        /// The subject reference of the moderator's event view.
        public let subject: SubjectUnion

        /// An array of CID hashes related to blobs for the moderator's event view.
        public let subjectBlobCIDs: [String]

        /// The creator of the event view.
        public let createdBy: String

        /// The date and time the event view was created.
        public let createdAt: Date

        /// The handle of the moderator. Optional.
        public let creatorHandle: String?

        /// The subject handle of the event view. Optional.
        public let subjectHandle: String?

        public init(id: Int, event: EventUnion, subject: SubjectUnion, subjectBlobCIDs: [String],
                    createdBy: String, createdAt: Date, creatorHandle: String? = nil, subjectHandle: String? = nil) {
            self.id = id
            self.event = event
            self.subject = subject
            self.subjectBlobCIDs = subjectBlobCIDs
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.creatorHandle = creatorHandle
            self.subjectHandle = subjectHandle
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.id = try container.decode(Int.self, forKey: .id)
            self.event = try container.decode(EventUnion.self, forKey: .event)
            self.subject = try container.decode(SubjectUnion.self, forKey: .subject)
            self.subjectBlobCIDs = try container.decode([String].self, forKey: .subjectBlobCIDs)
            self.createdBy = try container.decode(String.self, forKey: .createdBy)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.creatorHandle = try container.decodeIfPresent(String.self, forKey: .creatorHandle)
            self.subjectHandle = try container.decodeIfPresent(String.self, forKey: .subjectHandle)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.id, forKey: .id)
            try container.encode(self.event, forKey: .event)
            try container.encode(self.subject, forKey: .subject)
            try container.encode(self.subjectBlobCIDs, forKey: .subjectBlobCIDs)
            try container.encode(self.createdBy, forKey: .createdBy)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
            try container.encodeIfPresent(self.creatorHandle, forKey: .creatorHandle)
            try container.encodeIfPresent(self.subjectHandle, forKey: .subjectHandle)
        }

        enum CodingKeys: String, CodingKey {
            case id
            case event
            case subject
            case subjectBlobCIDs = "subjectBlobCids"
            case createdBy
            case createdAt
            case creatorHandle
            case subjectHandle
        }

        // Unions
        /// A reference containing the list of event views.
        public enum EventUnion: ATUnionProtocol {

            /// A takedown event.
            case moderationEventTakedown(ToolsOzoneLexicon.Moderation.EventTakedownDefinition)

            /// A reverse takedown event.
            case moderationEventReverseTakedown(ToolsOzoneLexicon.Moderation.EventReverseTakedownDefinition)

            /// A comment event.
            case moderationEventComment(ToolsOzoneLexicon.Moderation.EventCommentDefinition)

            /// A report event.
            case moderationEventReport(ToolsOzoneLexicon.Moderation.EventReportDefinition)

            /// A label event.
            case moderationEventLabel(ToolsOzoneLexicon.Moderation.EventLabelDefinition)

            /// An acknowledgement event.
            case moderationEventAcknowledge(ToolsOzoneLexicon.Moderation.EventAcknowledgeDefinition)

            /// An escalation event.
            case moderationEventEscalate(ToolsOzoneLexicon.Moderation.EventEscalateDefinition)

            /// A mute event.
            case moderationEventMute(ToolsOzoneLexicon.Moderation.EventMuteDefinition)

            /// An unmute event.
            case moderationEventUnmute(ToolsOzoneLexicon.Moderation.EventUnmuteDefinition)

            /// A mute reporter event.
            case moderationEventMuteReporter(ToolsOzoneLexicon.Moderation.EventMuteReporterDefinition)

            /// An unmute reporter event.
            case moderationEventUnmuteReporter(ToolsOzoneLexicon.Moderation.EventUnmuteReporterDefinition)

            /// An email event.
            case moderationEventEmail(ToolsOzoneLexicon.Moderation.EventEmailDefinition)

            /// A resolve appeal event.
            case moderationEventResolveAppeal(ToolsOzoneLexicon.Moderation.EventResolveAppealDefinition)

            /// A diversion event.
            case moderationEventDivert(ToolsOzoneLexicon.Moderation.EventDivertDefinition)

            /// A tag event.
            case moderationEventTag(ToolsOzoneLexicon.Moderation.EventTagDefinition)

            /// An account event.
            case moderationEventAccount(ToolsOzoneLexicon.Moderation.AccountEventDefinition)

            /// An identity event.
            case moderationEventIdentity(ToolsOzoneLexicon.Moderation.IdentityEventDefinition)

            /// A record event.
            case moderationEventRecord(ToolsOzoneLexicon.Moderation.RecordEventDefinition)

            /// A priority score event.
            case moderationEventPriorityScore(ToolsOzoneLexicon.Moderation.EventPriorityScoreDefinition)

            /// An age assurance event.
            case moderationEventAgeAssurance(ToolsOzoneLexicon.Moderation.AgeAssuranceEventDefinition)

            /// An age assurance override event.
            case moderationEventAgeAssuranceOverride(ToolsOzoneLexicon.Moderation.AgeAssuranceOverrideEventDefinition)

            /// A revoke account credentials event.
            case moderationEventRevokeAccountCredentials(ToolsOzoneLexicon.Moderation.RevokeAccountCredentialsEventDefinition)

            /// A schedule takedown event.
            case moderationEventScheduleTakedown(ToolsOzoneLexicon.Moderation.ScheduleTakedownEventDefinition)

            /// A cancel scheduled takedown event.
            case moderationEventCancelScheduledTakedown(ToolsOzoneLexicon.Moderation.CancelScheduledTakedownEventDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "tools.ozone.moderation.defs#modEventTakedown":
                        self = .moderationEventTakedown(try ToolsOzoneLexicon.Moderation.EventTakedownDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventReverseTakedown":
                        self = .moderationEventReverseTakedown(try ToolsOzoneLexicon.Moderation.EventReverseTakedownDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventComment":
                        self = .moderationEventComment(try ToolsOzoneLexicon.Moderation.EventCommentDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventReport":
                        self = .moderationEventReport(try ToolsOzoneLexicon.Moderation.EventReportDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventLabel":
                        self = .moderationEventLabel(try ToolsOzoneLexicon.Moderation.EventLabelDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventAcknowledge":
                        self = .moderationEventAcknowledge(try ToolsOzoneLexicon.Moderation.EventAcknowledgeDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventEscalate":
                        self = .moderationEventEscalate(try ToolsOzoneLexicon.Moderation.EventEscalateDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventMute":
                        self = .moderationEventMute(try ToolsOzoneLexicon.Moderation.EventMuteDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventUnmute":
                        self = .moderationEventUnmute(try ToolsOzoneLexicon.Moderation.EventUnmuteDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventMuteReporter":
                        self = .moderationEventMuteReporter(try ToolsOzoneLexicon.Moderation.EventMuteReporterDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventUnmuteReporter":
                        self = .moderationEventUnmuteReporter(try ToolsOzoneLexicon.Moderation.EventUnmuteReporterDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventEmail":
                        self = .moderationEventEmail(try ToolsOzoneLexicon.Moderation.EventEmailDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventResolveAppeal":
                        self = .moderationEventResolveAppeal(try ToolsOzoneLexicon.Moderation.EventResolveAppealDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventDivert":
                        self = .moderationEventDivert(try ToolsOzoneLexicon.Moderation.EventDivertDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventTag":
                        self = .moderationEventTag(try ToolsOzoneLexicon.Moderation.EventTagDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#accountEvent":
                        self = .moderationEventAccount(try ToolsOzoneLexicon.Moderation.AccountEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#identityEvent":
                        self = .moderationEventIdentity(try ToolsOzoneLexicon.Moderation.IdentityEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#recordEvent":
                        self = .moderationEventRecord(try ToolsOzoneLexicon.Moderation.RecordEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventPriorityScore":
                        self = .moderationEventPriorityScore(try ToolsOzoneLexicon.Moderation.EventPriorityScoreDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#ageAssuranceEvent":
                        self = .moderationEventAgeAssurance(try ToolsOzoneLexicon.Moderation.AgeAssuranceEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#ageAssuranceOverrideEvent":
                        self = .moderationEventAgeAssuranceOverride(try ToolsOzoneLexicon.Moderation.AgeAssuranceOverrideEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#revokeAccountCredentialsEvent":
                      self = .moderationEventRevokeAccountCredentials(try ToolsOzoneLexicon.Moderation.RevokeAccountCredentialsEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#scheduleTakedownEvent":
                        self = .moderationEventScheduleTakedown(try ToolsOzoneLexicon.Moderation.ScheduleTakedownEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#cancelScheduledTakedownEvent":
                        self = .moderationEventCancelScheduledTakedown(try ToolsOzoneLexicon.Moderation.CancelScheduledTakedownEventDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .moderationEventTakedown(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventTakedown", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventReverseTakedown(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventReverseTakedown", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventComment(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventComment", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventReport(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventReport", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventLabel(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventLabel", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventAcknowledge(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventAcknowledge", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventEscalate(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventEscalate", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventMute(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventMute", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventUnmute(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventUnmute", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventMuteReporter(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventMuteReporter", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventUnmuteReporter(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventUnmuteReporter", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventEmail(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventEmail", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventResolveAppeal(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventResolveAppeal", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventDivert(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventDivert", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventTag(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventTag", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventAccount(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#accountEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventIdentity(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#identityEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventRecord(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#recordEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventPriorityScore(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventPriorityScore", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventAgeAssurance(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#ageAssuranceEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventAgeAssuranceOverride(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#ageAssuranceOverrideEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventRevokeAccountCredentials(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#revokeAccountCredentialsEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventScheduleTakedown(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#scheduleTakedownEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventCancelScheduledTakedown(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#cancelScheduledTakedownEvent", forKey: .type)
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

        /// A reference containing the list of repository references.
        public enum SubjectUnion: Sendable, Codable {

            /// A repository reference.
            case repositoryReference(ComAtprotoLexicon.Admin.RepositoryReferenceDefinition)

            /// A strong reference.
            case strongReference(ComAtprotoLexicon.Repository.StrongReference)

            /// A message reference for a conversation.
            case messageReference(ChatBskyLexicon.Conversation.MessageReferenceDefinition)

            public init(from decoder: Decoder) throws {
                let container = try decoder.singleValueContainer()

                if let value = try? container.decode(ComAtprotoLexicon.Admin.RepositoryReferenceDefinition.self) {
                    self = .repositoryReference(value)
                } else if let value = try? container.decode(ComAtprotoLexicon.Repository.StrongReference.self) {
                    self = .strongReference(value)
                } else if let value = try? container.decode(ChatBskyLexicon.Conversation.MessageReferenceDefinition.self) {
                    self = .messageReference(value)
                } else {
                    throw DecodingError.typeMismatch(
                        SubjectUnion.self, DecodingError.Context(
                            codingPath: decoder.codingPath, debugDescription: "Unknown SubjectUnion type"))
                }
            }

            public func encode(to encoder: Encoder) throws {
                var container = encoder.singleValueContainer()

                switch self {
                    case .repositoryReference(let repositoryReference):
                        try container.encode(repositoryReference)
                    case .strongReference(let strongReference):
                        try container.encode(strongReference)
                    case .messageReference(let messageReference):
                        try container.encode(messageReference)
                }
            }
        }
    }

    /// A definition model for a detailed moderation event view
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventViewDetailDefinition: Sendable, Codable {

        /// The ID of the moderator's event view.
        public let id: Int

        /// The type of the moderator's event view.
        public let event: ModerationEventViewDetailUnion

        /// The subject reference of the moderator's event view.
        public let subject: ModerationEventViewDetailSubjectUnion

        /// An array of blobs for a moderator to look at.
        public let subjectBlobs: [ToolsOzoneLexicon.Moderation.BlobViewDefinition]

        /// The creator of the event view.
        public let createdBy: String

        /// The date and time the event view was created.
        public let createdAt: Date

        public init(id: Int, event: ModerationEventViewDetailUnion, subject: ModerationEventViewDetailSubjectUnion,
                    subjectBlobs: [ToolsOzoneLexicon.Moderation.BlobViewDefinition], createdBy: String, createdAt: Date) {
            self.id = id
            self.event = event
            self.subject = subject
            self.subjectBlobs = subjectBlobs
            self.createdBy = createdBy
            self.createdAt = createdAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.id = try container.decode(Int.self, forKey: .id)
            self.event = try container.decode(ModerationEventViewDetailUnion.self, forKey: .event)
            self.subject = try container.decode(ModerationEventViewDetailSubjectUnion.self, forKey: .subject)
            self.subjectBlobs = try container.decode([ToolsOzoneLexicon.Moderation.BlobViewDefinition].self, forKey: .subjectBlobs)
            self.createdBy = try container.decode(String.self, forKey: .createdBy)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.id, forKey: .id)
            try container.encode(self.event, forKey: .event)
            try container.encode(self.subject, forKey: .subject)
            try container.encode(self.subjectBlobs, forKey: .subjectBlobs)
            try container.encode(self.createdBy, forKey: .createdBy)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
        }

        enum CodingKeys: CodingKey {
            case id
            case event
            case subject
            case subjectBlobs
            case createdBy
            case createdAt
        }

        // Unions
        ///
        public enum ModerationEventViewDetailUnion: ATUnionProtocol {

            /// A takedown event.
            case moderationEventTakedown(ToolsOzoneLexicon.Moderation.EventTakedownDefinition)

            /// A reverse takedown event.
            case moderationEventReverseTakedown(ToolsOzoneLexicon.Moderation.EventReverseTakedownDefinition)

            /// A comment event.
            case moderationEventComment(ToolsOzoneLexicon.Moderation.EventCommentDefinition)

            /// A report event.
            case moderationEventReport(ToolsOzoneLexicon.Moderation.EventReportDefinition)

            /// A label event.
            case moderationEventLabel(ToolsOzoneLexicon.Moderation.EventLabelDefinition)

            /// An acknowledgment event.
            case moderationEventAcknowledge(ToolsOzoneLexicon.Moderation.EventAcknowledgeDefinition)

            /// An escalation event.
            case moderationEventEscalate(ToolsOzoneLexicon.Moderation.EventEscalateDefinition)

            /// A mute event.
            case moderationEventMute(ToolsOzoneLexicon.Moderation.EventMuteDefinition)

            /// An unmute event.
            case moderationEventUnmute(ToolsOzoneLexicon.Moderation.EventUnmuteDefinition)

            /// A mute reporter event.
            case moderationEventMuteReporter(ToolsOzoneLexicon.Moderation.EventMuteReporterDefinition)

            /// An unmute reporter event.
            case moderationEventUnmuteReporter(ToolsOzoneLexicon.Moderation.EventUnmuteReporterDefinition)

            /// An email event.
            case moderationEventEmail(ToolsOzoneLexicon.Moderation.EventEmailDefinition)

            /// A resolve appeal event.
            case moderationEventResolveAppeal(ToolsOzoneLexicon.Moderation.EventResolveAppealDefinition)

            /// A divert event.
            case moderationEventDivert(ToolsOzoneLexicon.Moderation.EventDivertDefinition)

            /// A tag event.
            case moderationEventTag(ToolsOzoneLexicon.Moderation.EventTagDefinition)

            /// An account event.
            case accountEvent(ToolsOzoneLexicon.Moderation.AccountEventDefinition)

            /// An identity event.
            case identityEvent(ToolsOzoneLexicon.Moderation.IdentityEventDefinition)

            /// An record event.
            case recordEvent(ToolsOzoneLexicon.Moderation.RecordEventDefinition)

            /// A priority score event.
            case moderationEventPriorityScore(ToolsOzoneLexicon.Moderation.EventPriorityScoreDefinition)

            /// An age assurance event.
            case moderationEventAgeAssurance(ToolsOzoneLexicon.Moderation.AgeAssuranceEventDefinition)

            /// An age assurance override event.
            case moderationEventAgeAssuranceOverride(ToolsOzoneLexicon.Moderation.AgeAssuranceOverrideEventDefinition)

            /// A revoke account credentials event.
            case moderationEventRevokeAccountCredentials(ToolsOzoneLexicon.Moderation.RevokeAccountCredentialsEventDefinition)

            /// A schedule takedown event.
            case moderationEventScheduleTakedown(ToolsOzoneLexicon.Moderation.ScheduleTakedownEventDefinition)

            /// A cancel scheduled takedown event.
            case moderationEventCancelScheduledTakedown(ToolsOzoneLexicon.Moderation.CancelScheduledTakedownEventDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "tools.ozone.moderation.defs#modEventTakedown":
                        self = .moderationEventTakedown(try ToolsOzoneLexicon.Moderation.EventTakedownDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventReverseTakedown":
                        self = .moderationEventReverseTakedown(try ToolsOzoneLexicon.Moderation.EventReverseTakedownDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventComment":
                        self = .moderationEventComment(try ToolsOzoneLexicon.Moderation.EventCommentDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventReport":
                        self = .moderationEventReport(try ToolsOzoneLexicon.Moderation.EventReportDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventLabel":
                        self = .moderationEventLabel(try ToolsOzoneLexicon.Moderation.EventLabelDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventAcknowledge":
                        self = .moderationEventAcknowledge(try ToolsOzoneLexicon.Moderation.EventAcknowledgeDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventEscalate":
                        self = .moderationEventEscalate(try ToolsOzoneLexicon.Moderation.EventEscalateDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventMute":
                        self = .moderationEventMute(try ToolsOzoneLexicon.Moderation.EventMuteDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventUnmute":
                        self = .moderationEventUnmute(try ToolsOzoneLexicon.Moderation.EventUnmuteDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventMuteReporter":
                        self = .moderationEventMuteReporter(try ToolsOzoneLexicon.Moderation.EventMuteReporterDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventUnmuteReporter":
                        self = .moderationEventUnmuteReporter(try ToolsOzoneLexicon.Moderation.EventUnmuteReporterDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventEmail":
                        self = .moderationEventEmail(try ToolsOzoneLexicon.Moderation.EventEmailDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventResolveAppeal":
                        self = .moderationEventResolveAppeal(try ToolsOzoneLexicon.Moderation.EventResolveAppealDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventDivert":
                        self = .moderationEventDivert(try ToolsOzoneLexicon.Moderation.EventDivertDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventTag":
                        self = .moderationEventTag(try ToolsOzoneLexicon.Moderation.EventTagDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#accountEvent":
                        self = .accountEvent(try ToolsOzoneLexicon.Moderation.AccountEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#identityEvent":
                        self = .identityEvent(try ToolsOzoneLexicon.Moderation.IdentityEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#recordEvent":
                        self = .recordEvent(try ToolsOzoneLexicon.Moderation.RecordEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#modEventPriorityScore":
                        self = .moderationEventPriorityScore(try ToolsOzoneLexicon.Moderation.EventPriorityScoreDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#ageAssuranceEvent":
                        self = .moderationEventAgeAssurance(try ToolsOzoneLexicon.Moderation.AgeAssuranceEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#ageAssuranceOverrideEvent":
                        self = .moderationEventAgeAssuranceOverride(try ToolsOzoneLexicon.Moderation.AgeAssuranceOverrideEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#revokeAccountCredentialsEvent":
                        self = .moderationEventRevokeAccountCredentials(try ToolsOzoneLexicon.Moderation.RevokeAccountCredentialsEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#scheduleTakedownEvent":
                        self = .moderationEventScheduleTakedown(try ToolsOzoneLexicon.Moderation.ScheduleTakedownEventDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#cancelScheduledTakedownEvent":
                        self = .moderationEventCancelScheduledTakedown(try ToolsOzoneLexicon.Moderation.CancelScheduledTakedownEventDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .moderationEventTakedown(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventTakedown", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventReverseTakedown(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventReverseTakedown", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventComment(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventComment", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventReport(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventReport", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventLabel(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventLabel", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventAcknowledge(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventAcknowledge", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventEscalate(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventEscalate", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventMute(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventMute", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventUnmute(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventUnmute", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventMuteReporter(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventMuteReporter", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventUnmuteReporter(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventUnmuteReporter", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventEmail(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventEmail", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventResolveAppeal(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventResolveAppeal", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventDivert(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventDivert", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventTag(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventTag", forKey: .type)
                        try value.encode(to: encoder)
                    case .accountEvent(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#accountEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .identityEvent(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#identityEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .recordEvent(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#recordEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventPriorityScore(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#modEventPriorityScore", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventAgeAssurance(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#ageAssuranceEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventAgeAssuranceOverride(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#ageAssuranceOverrideEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventRevokeAccountCredentials(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#revokeAccountCredentialsEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventScheduleTakedown(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#scheduleTakedownEvent", forKey: .type)
                        try value.encode(to: encoder)
                    case .moderationEventCancelScheduledTakedown(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#cancelScheduledTakedownEvent", forKey: .type)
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

        ///
        public enum ModerationEventViewDetailSubjectUnion: Sendable, Codable {

            /// A repository reference.
            case repositoryReference(ComAtprotoLexicon.Admin.RepositoryReferenceDefinition)

            /// A strong reference.
            case strongReference(ComAtprotoLexicon.Repository.StrongReference)

            /// A message reference for a conversation.
            case messageReference(ChatBskyLexicon.Conversation.MessageReferenceDefinition)

            public init(from decoder: Decoder) throws {
                let container = try decoder.singleValueContainer()

                if let value = try? container.decode(ComAtprotoLexicon.Admin.RepositoryReferenceDefinition.self) {
                    self = .repositoryReference(value)
                } else if let value = try? container.decode(ComAtprotoLexicon.Repository.StrongReference.self) {
                    self = .strongReference(value)
                } else if let value = try? container.decode(ChatBskyLexicon.Conversation.MessageReferenceDefinition.self) {
                    self = .messageReference(value)
                } else {
                    throw DecodingError.typeMismatch(
                        ModerationEventViewDetailSubjectUnion.self, DecodingError.Context(
                            codingPath: decoder.codingPath, debugDescription: "Unknown ModerationEventViewDetailSubjectUnion type"))
                }
            }

            public func encode(to encoder: Encoder) throws {
                var container = encoder.singleValueContainer()

                switch self {
                    case .repositoryReference(let repositoryReference):
                        try container.encode(repositoryReference)
                    case .strongReference(let strongReference):
                        try container.encode(strongReference)
                    case .messageReference(let messageReference):
                        try container.encode(messageReference)
                }
            }
        }
    }

    /// A definition model for a subject's status view.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct SubjectStatusViewDefinition: Sendable, Codable {

        /// The ID of the status view.
        public let id: Int

        /// The subject reference of the status view.
        public let subject: SubjectUnion

        /// The hosting type of the status view.
        public let hosting: HostingUnion?

        /// An array of CID hashes related to blobs. Optional.
        public let subjectBlobCIDs: [String]?

        /// The handle of the subject related to the status. Optional.
        public let subjectRepoHandle: String?

        /// The date and time of the last update for the status view.
        ///
        /// - Note: According to the AT Protocol specifications: "Timestamp referencing when
        /// the last update was made to the moderation status of the subject."
        public let updatedAt: Date

        /// The date and time of the day the first event occurred.
        ///
        /// - Note: According to the AT Protocol specifications: "Timestamp referencing the first
        /// moderation status impacting event was emitted on the subject."
        public let createdAt: Date

        /// The review status of the subject.
        public let reviewState: ToolsOzoneLexicon.Moderation.SubjectReviewStateDefinition

        /// Any additional comments written about the subject. Optional.
        public let comment: String?

        /// The priority score of the subject.
        ///
        /// - Note: According to the AT Protocol specifications: "Numeric value representing the
        /// level of priority. Higher score means higher priority."
        public let priorityScore: Int?

        /// The date and time the subject's time to be muted has been lifted. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Sticky comment on the subject."
        public let muteUntil: Date?

        /// The date and time where the subject's muting period is lifted. Optional.
        public let muteReportingUntil: Date?

        /// The decentralized identifier (DID) of the reviewer that reviewed the subject. Optional.
        public let lastReviewedBy: String?

        /// The date and time the last reviewer looked at the subject. Optional.
        public let lastReviewedAt: Date?

        /// The date and time of the last report about the subject. Optional.
        public let lastReportedAt: Date?

        /// The date and time of the last appeal. Optional.
        public let lastAppealedAt: Date?

        /// Indicates whether the subject was taken down. Optional.
        public let isTakenDown: Bool?

        /// Indicates whether an appeal has been made. Optional.
        public let wasAppealed: Bool?

        /// The date and time the subject's suspension will be lifted. Optional.
        public let suspendUntil: Date?

        /// An array of tags. Optional.
        public let tags: [String]?

        /// Statistics about a user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Statistics related to the
        /// account subject."
        public let accountStats: AccountStatsDefinition?

        /// Statistics about a record's set items. Optional
        ///
        /// - Note: According to the AT Protocol specifications: "Statistics related to the record
        /// subjects authored by the subject's account."
        public let recordsStats: RecordsStatsDefinition?

        /// Information about the strikes that have been attached to the user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Strike information for the account
        /// (account-level only)."
        public let accountStrike: AccountStrikeDefinition?

        /// The current state for the user account with respect to age assurance. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Current age assurance state of
        /// the subject."
        public let ageAssuranceState: AgeAssuranceState?

        /// Whether the age assurance update was done by the user account or an admin. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Whether or not the last successful update
        /// to age assurance was made by the user or admin."
        public let ageAssuranceUpdatedBy: AgeAssuranceUpdatedBy?

        public init(id: Int, subject: SubjectUnion, hosting: HostingUnion?,
                    subjectBlobCIDs: [String]? = nil, subjectRepoHandle: String? = nil, updatedAt: Date, createdAt: Date,
                    reviewState: ToolsOzoneLexicon.Moderation.SubjectReviewStateDefinition, comment: String? = nil, priorityScore: Int? = nil,
                    muteUntil: Date? = nil, muteReportingUntil: Date? = nil, lastReviewedBy: String? = nil, lastReviewedAt: Date? = nil,
                    lastReportedAt: Date? = nil, lastAppealedAt: Date? = nil, isTakenDown: Bool? = nil, wasAppealed: Bool? = nil, suspendUntil: Date? = nil,
                    tags: [String]? = nil, accountStats: AccountStatsDefinition? = nil, recordsStats: RecordsStatsDefinition? = nil,
                    accountStrike: AccountStrikeDefinition? = nil, ageAssuranceState: AgeAssuranceState? = nil,
                    ageAssuranceUpdatedBy: AgeAssuranceUpdatedBy? = nil) {
            self.id = id
            self.subject = subject
            self.hosting = hosting
            self.subjectBlobCIDs = subjectBlobCIDs
            self.subjectRepoHandle = subjectRepoHandle
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.reviewState = reviewState
            self.comment = comment
            self.priorityScore = priorityScore.map { max(1, min($0, 100)) }
            self.muteUntil = muteUntil
            self.muteReportingUntil = muteReportingUntil
            self.lastReviewedBy = lastReviewedBy
            self.lastReviewedAt = lastReviewedAt
            self.lastReportedAt = lastReportedAt
            self.lastAppealedAt = lastAppealedAt
            self.isTakenDown = isTakenDown
            self.wasAppealed = wasAppealed
            self.suspendUntil = suspendUntil
            self.tags = tags
            self.accountStats = accountStats
            self.recordsStats = recordsStats
            self.accountStrike = accountStrike
            self.ageAssuranceState = ageAssuranceState
            self.ageAssuranceUpdatedBy = ageAssuranceUpdatedBy
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.id = try container.decode(Int.self, forKey: .id)
            self.subject = try container.decode(SubjectUnion.self, forKey: .subject)
            self.hosting = try container.decodeIfPresent(HostingUnion.self, forKey: .hosting)
            self.subjectBlobCIDs = try container.decodeIfPresent([String].self, forKey: .subjectBlobCIDs)
            self.subjectRepoHandle = try container.decodeIfPresent(String.self, forKey: .subjectRepoHandle)
            self.updatedAt = try container.decodeDate(forKey: .updatedAt)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.reviewState = try container.decode(ToolsOzoneLexicon.Moderation.SubjectReviewStateDefinition.self, forKey: .reviewState)
            self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
            self.priorityScore = try container.decodeIfPresent(Int.self, forKey: .priorityScore)
            self.muteUntil = try container.decodeDateIfPresent(forKey: .muteUntil)
            self.muteReportingUntil = try container.decodeDateIfPresent(forKey: .muteReportingUntil)
            self.lastReviewedBy = try container.decodeIfPresent(String.self, forKey: .lastReviewedBy)
            self.lastReviewedAt = try container.decodeDateIfPresent(forKey: .lastReviewedAt)
            self.lastReportedAt = try container.decodeDateIfPresent(forKey: .lastReportedAt)
            self.lastAppealedAt = try container.decodeDateIfPresent(forKey: .lastAppealedAt)
            self.isTakenDown = try container.decodeIfPresent(Bool.self, forKey: .isTakenDown)
            self.wasAppealed = try container.decodeIfPresent(Bool.self, forKey: .wasAppealed)
            self.suspendUntil = try container.decodeDateIfPresent(forKey: .suspendUntil)
            self.tags = try container.decodeIfPresent([String].self, forKey: .tags)
            self.accountStats = try container.decodeIfPresent(AccountStatsDefinition.self, forKey: .accountStats)
            self.recordsStats = try container.decodeIfPresent(RecordsStatsDefinition.self, forKey: .recordsStats)
            self.accountStrike = try container.decodeIfPresent(AccountStrikeDefinition.self, forKey: .accountStrike)
            self.ageAssuranceState = try container.decodeIfPresent(AgeAssuranceState.self, forKey: .ageAssuranceState)
            self.ageAssuranceUpdatedBy = try container.decodeIfPresent(AgeAssuranceUpdatedBy.self, forKey: .ageAssuranceUpdatedBy)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.id, forKey: .id)
            try container.encode(self.subject, forKey: .subject)
            try container.encodeIfPresent(self.hosting, forKey: .hosting)
            try container.encodeIfPresent(self.subjectBlobCIDs, forKey: .subjectBlobCIDs)
            try container.encodeIfPresent(self.subjectRepoHandle, forKey: .subjectRepoHandle)
            try container.encodeDate(self.updatedAt, forKey: .updatedAt)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
            try container.encode(self.reviewState, forKey: .reviewState)
            try container.encodeIfPresent(self.comment, forKey: .comment)

            if let priorityScore = self.priorityScore {
                let finalPriorityScore = max(1, min(priorityScore, 100))
                try container.encodeIfPresent(finalPriorityScore, forKey: .priorityScore)
            }

            try container.encodeDateIfPresent(self.muteUntil, forKey: .muteUntil)
            try container.encodeDateIfPresent(self.muteReportingUntil, forKey: .muteReportingUntil)
            try container.encodeIfPresent(self.lastReviewedBy, forKey: .lastReviewedBy)
            try container.encodeDateIfPresent(self.lastReviewedAt, forKey: .lastReviewedAt)
            try container.encodeDateIfPresent(self.lastReportedAt, forKey: .lastReportedAt)
            try container.encodeDateIfPresent(self.lastAppealedAt, forKey: .lastAppealedAt)
            try container.encodeIfPresent(self.isTakenDown, forKey: .isTakenDown)
            try container.encodeIfPresent(self.wasAppealed, forKey: .wasAppealed)
            try container.encodeDateIfPresent(self.suspendUntil, forKey: .suspendUntil)
            try container.encode(self.tags, forKey: .tags)
            try container.encodeIfPresent(self.accountStats, forKey: .accountStats)
            try container.encodeIfPresent(self.recordsStats, forKey: .recordsStats)
            try container.encodeIfPresent(self.accountStrike, forKey: .accountStrike)
            try container.encodeIfPresent(self.ageAssuranceState, forKey: .ageAssuranceState)
            try container.encodeIfPresent(self.ageAssuranceUpdatedBy, forKey: .ageAssuranceUpdatedBy)
        }

        enum CodingKeys: String, CodingKey {
            case id
            case subject
            case hosting
            case subjectBlobCIDs = "subjectBlobCids"
            case subjectRepoHandle
            case updatedAt
            case createdAt
            case reviewState
            case comment
            case priorityScore
            case muteUntil
            case muteReportingUntil
            case lastReviewedBy
            case lastReviewedAt
            case lastReportedAt
            case lastAppealedAt
            case isTakenDown = "takendown"
            case wasAppealed = "appealed"
            case suspendUntil
            case tags
            case accountStats
            case recordsStats
            case accountStrike
            case ageAssuranceState
            case ageAssuranceUpdatedBy
        }

        // Enums
        /// The current state for the user account with respect to age assurance.
        public enum AgeAssuranceState: Sendable, Codable, ATLexiconKnownValue {

            /// The state is pending.
            case pending

            /// The state is assured.
            case assured

            /// The state is unknown.
            case unknown

            /// The state is reset.
            case reset

            /// The state is blocked.
            case blocked

            /// A custom string value that the object may contain.
            case customString(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .pending:
                        return "pending"
                    case .assured:
                        return "assured"
                    case .unknown:
                        return "unknown"
                    case .reset:
                        return "reset"
                    case .blocked:
                        return "blocked"
                    case .customString(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "pending":
                        self = .pending
                    case "assured":
                        self = .assured
                    case "unknown":
                        self = .unknown
                    case "reset":
                        self = .reset
                    case "blocked":
                        self = .blocked
                    default:
                        self = .customString(rawValue)
                }
            }
        }

        /// Whether the age assurance update was done by the user account or an admin.
        public enum AgeAssuranceUpdatedBy: Sendable, Codable, ATLexiconKnownValue {

            /// The age assurance update was updated by an admin.
            case admin

            /// The age assurance update was updated by the user account.
            case user

            /// A custom string value that the object may contain.
            case customString(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .admin:
                        return "admin"
                    case .user:
                        return "user"
                    case .customString(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "admin":
                        self = .admin
                    case "user":
                        self = .user
                    default:
                        self = .customString(rawValue)
                }
            }
        }

        // Unions
        /// The subject reference of the status view.
        public enum SubjectUnion: ATUnionProtocol {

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

        /// The hosting type of the status view.
        public enum HostingUnion: ATUnionProtocol {

            /// A repository reference.
            case accountHosting(ToolsOzoneLexicon.Moderation.AccountHostingDefinition)

            /// A strong reference.
            case recordHosting(ToolsOzoneLexicon.Moderation.RecordHostingDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "tools.ozone.moderation.defs#accountHosting":
                        self = .accountHosting(try ToolsOzoneLexicon.Moderation.AccountHostingDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#recordHosting":
                        self = .recordHosting(try ToolsOzoneLexicon.Moderation.RecordHostingDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .accountHosting(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#accountHosting", forKey: .type)
                        try value.encode(to: encoder)
                    case .recordHosting(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#recordHosting", forKey: .type)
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

    /// A definition model for a subject view.
    ///
    /// - Note: According to the AT Protocol specifications: "Detailed view of a subject.
    /// For record subjects, the author's repo and profile will be returned."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct SubjectViewDefinition: Sendable, Codable {

        /// A  tag describing a possible subject for reporting.
        public let type: ComAtprotoLexicon.Moderation.SubjectTypeDefinition

        /// The subject itself.
        public let subject: String

        /// The status of the subject. Optional.
        public let status: SubjectStatusViewDefinition?

        /// The subject's repository. Optional.
        public let repository: RepositoryViewDetailDefinition?

        /// The subject's profile. Optional.
        public let profile: ProfileUnion?

        /// The subject's record. Optional.
        public let record: RecordViewDetailDefinition?

        enum CodingKeys: String, CodingKey {
            case type
            case subject
            case status
            case repository = "repo"
            case profile
            case record
        }

        // Unions
        /// The subject's profile.
        public enum ProfileUnion: ATUnionProtocol {

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()

                switch self {
                    case .unknown(_, let dictionary):
                        try container.encode(dictionary)
                }
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }

    /// A definition model for statistics about a user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Statistics about a particular
    /// account subject."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blame/main/lexicons/tools/ozone/moderation/defs.json
    public struct AccountStatsDefinition: Sendable, Codable {

        /// The number of reports related to the user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Statistics about a particular
        /// account subject."
        public let reportCount: Int?

        /// The number of appeals related to the user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Total number of reports on
        /// the account."
        public let appealCount: Int?

        /// The number of times the user account has been suspended. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of times the account
        /// was suspended."
        public let suspendCount: Int?

        /// The number of escalations related to the user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of times the account
        /// was escalated."
        public let escalateCount: Int?

        /// The number of times the user account has been taken down. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of times the account was
        /// taken down."
        public let takedownCount: Int?
    }

    /// A definition model for statistics about a record's set items.
    ///
    /// - Note: According to the AT Protocol specifications: "Statistics about a set of record
    /// subject items."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blame/main/lexicons/tools/ozone/moderation/defs.json
    public struct RecordsStatsDefinition: Sendable, Codable {

        /// Total total number of reports on the record's set items. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Cumulative sum of the number of
        /// reports on the items in the set."
        public let totalReports: Int?

        /// The total number of reported set items.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of items that were
        /// reported at least once."
        public let reportedCount: Int?

        /// The total number of set items that have been escalated. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of items that were
        /// escalated at least once."
        public let escalatedCount: Int?

        /// The total number of set items that have has their reports appealed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of items that were
        /// appealed at least once."
        public let appealedCount: Int?

        /// The total number of set items. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Total number of items in
        /// the set."
        public let subjectCount: Int?

        /// The total number of set items currently in the `reviewOpen` or
        /// `reviewEscalated` state. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of items currently in
        /// 'reviewOpen' or 'reviewEscalated' state."
        public let pendingCount: Int?

        /// The total number of set items currently in the `reviewNone` or `reviewClosed` state.
        /// Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of items currently in
        /// 'reviewNone' or 'reviewClosed' state"
        public let processedCount: Int?

        /// The total number of set items that have been taken down. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of items currently
        /// taken down"
        public let takendownCount: Int?
    }

    /// A definition model for the user account's strike information.
    ///
    /// - Note: According to the AT Protocol specifications: "Strike information for an account."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct AccountStrikeDefinition: Sendable, Codable {

        /// The number of strikes that are active on the user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Current number of active strikes
        /// (excluding expired strikes)."
        public let activeStrikeCount: Int?

        /// The total number of strikes on the user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Total number of strikes ever received
        /// (including expired strikes)."
        public let totalStrikeCount: Int?

        /// The date and time the most recent account strike was given to the user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Timestamp of the first strike received."
        public let firstStrikeAt: Date?

        /// The date and time the most recent account strike was given to the user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Timestamp of the most recent
        /// strike received."
        public let lastStrikeAt: Date?

        public init(activeStrikeCount: Int?, totalStrikeCount: Int?, firstStrikeAt: Date?, lastStrikeAt: Date?) {
            self.activeStrikeCount = activeStrikeCount
            self.totalStrikeCount = totalStrikeCount
            self.firstStrikeAt = firstStrikeAt
            self.lastStrikeAt = lastStrikeAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.activeStrikeCount = try container.decodeIfPresent(Int.self, forKey: .activeStrikeCount)
            self.totalStrikeCount = try container.decodeIfPresent(Int.self, forKey: .totalStrikeCount)
            self.firstStrikeAt = try container.decodeDateIfPresent(forKey: .firstStrikeAt)
            self.lastStrikeAt = try container.decodeDateIfPresent(forKey: .lastStrikeAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.activeStrikeCount, forKey: .activeStrikeCount)
            try container.encodeIfPresent(self.totalStrikeCount, forKey: .totalStrikeCount)
            try container.encodeDateIfPresent(self.firstStrikeAt, forKey: .firstStrikeAt)
            try container.encodeDateIfPresent(self.lastStrikeAt, forKey: .lastStrikeAt)
        }

        enum CodingKeys: String, CodingKey {
            case activeStrikeCount
            case totalStrikeCount
            case firstStrikeAt
            case lastStrikeAt
        }
    }

    /// A definition model for the subject review state.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public enum SubjectReviewStateDefinition: String, Sendable, Codable {

        /// Moderator review status of a subject: Open. Indicates that the subject needs to be
        /// reviewed by a moderator.
        ///
        /// - Note: The above documentation was taken directly from the AT Protocol specifications.
        case open = "reviewOpen"

        /// Moderator review status of a subject: Escalated. Indicates that the subject was
        /// escalated for review by a moderator.
        ///
        /// - Note: The above documentation was taken directly from the AT Protocol specifications.
        case escalated = "reviewEscalated"

        /// Moderator review status of a subject: Closed. Indicates that the subject was already
        /// reviewed and resolved by a moderator.
        ///
        /// - Note: The above documentation was taken directly from the AT Protocol specifications.
        case closed = "reviewClosed"

        /// Moderator review status of a subject: Unnecessary. Indicates that the subject does
        /// not need a review at the moment but there
        /// is probably some moderation related metadata available for it
        ///
        /// - Note: The above documentation was taken directly from the AT Protocol specifications.
        case none = "reviewNone"
    }

    /// A definition model for an event takedown.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventTakedownDefinition: Sendable, Codable {

        /// Any additional comments for the takedown event. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Take down a subject permanently
        /// or temporarily."
        public let comment: String?

        /// The amount of time (in hours) for the user to be considered takendown. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Indicates how long the takedown
        /// should be in effect before automatically expiring."
        public let durationInHours: Int?

        /// Indicates whether the remaining reports on the content created by the user account will
        /// be resolved. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "If true, all other reports on
        /// content authored by this account will be resolved (acknowledged)."
        public let acknowledgeAccountSubjects: Bool?

        /// An array of keywords and names of  policies that influenced the decision. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Names/Keywords of the policies
        /// that drove the decision."
        public let policies: [String]?

        /// The Severity level (`sev`) of the violation. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Severity level of the violation (e.g.,
        /// 'sev-0', 'sev-1', 'sev-2', etc.)."
        public let severityLevel: String?

        /// The total number of strikes the user account will receive. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of strikes to assign to the user
        /// for this violation."
        public let strikeCount: Int?

        /// The date and time the strike(s) will expire. Optional.
        ///
        /// If left empty and there are strikes inputted, the strikes will stick to the
        /// user account indefinetly.
        ///
        /// - Note: According to the AT Protocol specifications: "When the strike should expire. If not
        /// provided, the strike never expires."
        public let strikeExpiresAt: Date?

        public init(comment: String? = nil, durationInHours: Int? = nil, acknowledgeAccountSubjects: Bool? = nil, policies: [String]? = nil, severityLevel: String? = nil, strikeCount: Int? = nil, strikeExpiresAt: Date? = nil) {
            self.comment = comment
            self.durationInHours = durationInHours
            self.acknowledgeAccountSubjects = acknowledgeAccountSubjects
            self.policies = policies
            self.severityLevel = severityLevel
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
            self.durationInHours = try container.decodeIfPresent(Int.self, forKey: .durationInHours)
            self.acknowledgeAccountSubjects = try container.decodeIfPresent(Bool.self, forKey: .acknowledgeAccountSubjects)
            self.policies = try container.decodeIfPresent([String].self, forKey: .policies)
            self.severityLevel = try container.decodeIfPresent(String.self, forKey: .severityLevel)
            self.strikeCount = try container.decodeIfPresent(Int.self, forKey: .strikeCount)
            self.strikeExpiresAt = try container.decodeDateIfPresent(forKey: .strikeExpiresAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.comment, forKey: .comment)
            try container.encodeIfPresent(self.durationInHours, forKey: .durationInHours)
            try container.encodeIfPresent(self.acknowledgeAccountSubjects, forKey: .acknowledgeAccountSubjects)
            try container.truncatedEncodeIfPresent(self.policies, forKey: .policies, upToArrayLength: 5)
            try container.encodeIfPresent(self.severityLevel, forKey: .severityLevel)
            try container.encodeIfPresent(self.strikeCount, forKey: .strikeCount)
            try container.encodeDateIfPresent(self.strikeExpiresAt, forKey: .strikeExpiresAt)
        }

        enum CodingKeys: CodingKey {
            case comment
            case durationInHours
            case acknowledgeAccountSubjects
            case policies
            case severityLevel
            case strikeCount
            case strikeExpiresAt
        }
    }

    /// A definition model for a reverse takedown event.
    ///
    /// - Note: According to the AT Protocol specifications: "Revert take down action on
    /// a subject."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventReverseTakedownDefinition: Sendable, Codable {

        /// Any comments for the reverse takedown event. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Describe reasoning behind
        /// the reversal."
        public let comment: String?

        /// An array of keywords and names of the policy infractions. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Names/Keywords of the policy infraction
        /// for which takedown is being reversed."
        public let policies: [String]?

        /// The Severity level (`sev`) of the violation. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Severity level of the violation.
        /// Usually set from the last policy infraction's severity."
        public let severityLevel: String?

        /// The total number of strikes that will be removed from the user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of strikes to subtract from the
        /// user's strike count. Usually set from the last policy infraction's severity."
        public let strikeCount: Int?

        public init(comment: String?, policies: [String]?, severityLevel: String?, strikeCount: Int?) {
            self.comment = comment
            self.policies = policies
            self.severityLevel = severityLevel
            self.strikeCount = strikeCount
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
            self.policies = try container.decodeIfPresent([String].self, forKey: .policies)
            self.severityLevel = try container.decodeIfPresent(String.self, forKey: .severityLevel)
            self.strikeCount = try container.decodeIfPresent(Int.self, forKey: .strikeCount)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.comment, forKey: .comment)
            try container.truncatedEncodeIfPresent(self.policies, forKey: .policies, upToArrayLength: 5)
            try container.encodeIfPresent(self.severityLevel, forKey: .severityLevel)
            try container.encodeIfPresent(self.strikeCount, forKey: .strikeCount)
        }

        enum CodingKeys: CodingKey {
            case comment
            case policies
            case severityLevel
            case strikeCount
        }
    }

    /// A definition model for an resolved appeal event.
    ///
    /// - Note: According to the AT Protocol specifications: "Resolve appeal on a subject."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventResolveAppealDefinition: Sendable, Codable {

        /// Any comments for the moderator's appeal resolution event. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Describe resolution."
        public let comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }

    /// A definition model for a comment event.
    ///
    /// - Note: According to the AT Protocol specifications: "Add a comment to a subject. An empty
    /// comment will clear any previously set sticky comment."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventCommentDefinition: Sendable, Codable {

        /// Any comment for the moderator's comment event. Optional.
        public let comment: String?

        /// Indicates whether the moderator event is sticky. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Make the comment persistent on the subject."
        public let isSticky: Bool?

        public init(comment: String? = nil, isSticky: Bool? = nil) {
            self.comment = comment
            self.isSticky = isSticky
        }

        enum CodingKeys: String, CodingKey {
            case comment
            case isSticky = "sticky"
        }
    }

    /// A definition model for a report event.
    ///
    /// - Note: According to the AT Protocol specifications: "Report a subject."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventReportDefinition: Sendable, Codable {

        /// Any comments for the moderator's report event. Optional.
        public var comment: String?

        /// Indicates whether the reporter has been muted. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Set to true if the reporter
        /// was muted from reporting at the time of the event. These reports won't impact
        /// the reviewState of the subject."
        public let isReporterMuted: Bool?

        /// The type of report.
        public let reportType: ComAtprotoLexicon.Moderation.ReasonTypeDefinition

        public init(comment: String? = nil, isReporterMuted: Bool? = nil, reportType: ComAtprotoLexicon.Moderation.ReasonTypeDefinition) {
            self.comment = comment
            self.isReporterMuted = isReporterMuted
            self.reportType = reportType
        }
    }

    /// A definition model for a label event.
    ///
    /// - Note: According to the AT Protocol specifications: "Apply/Negate labels on a subject"
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventLabelDefinition: Sendable, Codable {

        /// Any comments for the moderator's label event. Optional.
        public let comment: String?

        /// An array of labels that apply to a user.
        public let createLabelValues: [String]

        /// An array of labels that's applied to a user for the purpose of negating.
        public let negateLabelValues: [String]

        /// Indicates the duration of the label’s validity, applicable only to newly added labels.
        ///
        /// - Note: According to the AT Protocol specifications: "Indicates how long the label
        /// will remain on the subject. Only applies on labels that are being added."
        public let durationInHours: Int?

        public init(comment: String? = nil, createLabelValues: [String], negateLabelValues: [String], durationInHours: Int? = nil) {
            self.comment = comment
            self.createLabelValues = createLabelValues
            self.negateLabelValues = negateLabelValues
            self.durationInHours = durationInHours
        }

        enum CodingKeys: String, CodingKey {
            case comment
            case createLabelValues = "createLabelVals"
            case negateLabelValues = "negateLabelVals"
            case durationInHours
        }
    }

    /// A definition model for setting the subject's priority score.
    ///
    /// - Note: According to the AT Protocol specifications: "Set priority score of the subject.
    /// Higher score means higher priority."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventPriorityScoreDefinition: Sendable, Codable {

        /// Any comments for the subject's priority score. Optional.
        public let comment: String?

        /// The priority score of the subject.
        public var score: Int

        public init(comment: String?, score: Int) {
            self.comment = comment
            self.score = score
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
            self.score = try container.decode(Int.self, forKey: .score)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeIfPresent(self.comment, forKey: .comment)

            let finalScore = max(1, min(self.score, 100))
            try container.encode(finalScore, forKey: .score)
        }

        enum CodingKeys: CodingKey {
            case comment
            case score
        }
    }

    /// A definition model for age assurance information directly provided by users.
    ///
    /// - Note: According to the AT Protocol specifications: "Age assurance info coming directly from users.
    /// Only works on DID subjects."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct AgeAssuranceEventDefinition: Sendable, Codable {

        /// The date and time the age assurance flow completed.
        ///
        /// - Note: According to the AT Protocol specifications: "The date and time of this
        /// write operation."
        public let createdAt: Date

        /// The age assurance flow's status.
        ///
        /// - Note: According to the AT Protocol specifications: "The status of the age assurance process."
        public let status: Status

        /// A UUID-formatted identifier of the age assurance attempt.
        ///
        /// - Note: According to the AT Protocol specifications: "The unique identifier for this instance of
        /// the age assurance flow, in UUID format."
        public let attemptID: String

        /// The IP address used when the age assurance flow began. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The IP address used when initiating the
        /// AA flow."
        public let initialIPAddress: String?

        /// The user agent used when the age assurance flow began. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The user agent used when initiating the
        /// AA flow."
        public let initialUserAgent: String?

        /// The IP address used when the age assurance flow completed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The IP address used when completing the
        /// AA flow"
        public let completedIPAddress: String?

        /// The user agent used when the age assurance flow completed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The user agent used when completing the
        /// AA flow."
        public let completedUserAgent: String?

        public init(createdAt: Date, status: Status, attemptID: String, initialIPAddress: String?, initialUserAgent: String?, completedIPAddress: String?,
                    completedUserAgent: String?) {
            self.createdAt = createdAt
            self.status = status
            self.attemptID = attemptID
            self.initialIPAddress = initialIPAddress
            self.initialUserAgent = initialUserAgent
            self.completedIPAddress = completedIPAddress
            self.completedUserAgent = completedUserAgent
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.status = try container.decode(Status.self, forKey: .status)
            self.attemptID = try container.decode(String.self, forKey: .attemptID)
            self.initialIPAddress = try container.decodeIfPresent(String.self, forKey: .initialIPAddress)
            self.initialUserAgent = try container.decodeIfPresent(String.self, forKey: .initialUserAgent)
            self.completedIPAddress = try container.decodeIfPresent(String.self, forKey: .completedIPAddress)
            self.completedUserAgent = try container.decodeIfPresent(String.self, forKey: .completedUserAgent)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeDate(self.createdAt, forKey: .createdAt)
            try container.encode(self.status, forKey: .status)
            try container.encode(self.attemptID, forKey: .attemptID)
            try container.encodeIfPresent(self.initialIPAddress, forKey: .initialIPAddress)
            try container.encodeIfPresent(self.initialUserAgent, forKey: .initialUserAgent)
            try container.encodeIfPresent(self.completedIPAddress, forKey: .completedIPAddress)
            try container.encodeIfPresent(self.completedUserAgent, forKey: .completedUserAgent)
        }

        enum CodingKeys: String, CodingKey {
            case createdAt
            case status
            case attemptID = "attemptId"
            case initialIPAddress = "initIp"
            case initialUserAgent = "initUa"
            case completedIPAddress = "completeIp"
            case completedUserAgent = "completeUa"
        }

        // Enums
        /// The age assurance flow's status.
        public enum Status: Sendable, Codable, ATLexiconKnownValue {

            /// The status is unknown.
            case unknown

            /// The status is pending.
            case pending

            /// The status is assured.
            case assured

            /// A custom string value the object may contain.
            case customString(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .unknown:
                        return "unknown"
                    case .pending:
                        return "pending"
                    case .assured:
                        return "assured"
                    case .customString(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "unknown":
                        self = .unknown
                    case "pending":
                        self = .pending
                    case "assured":
                        self = .assured
                    default:
                        self = .customString(rawValue)
                }
            }
        }
    }

    /// A definition model for moderators overriding an age assurance status.
    ///
    /// - Note: According to the AT Protocol specifications: "Age assurance status override by moderators.
    /// Only works on DID subjects."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct AgeAssuranceOverrideEventDefinition: Sendable, Codable {

        /// The status set by the moderator, overriding the status of the user account.
        ///
        /// - Note: According to the AT Protocol specifications: "The status to be set for the user decided
        /// by a moderator, overriding whatever value the user had previously. Use reset to default to
        /// original state."
        public let status: Status

        /// A comment attached to the operation.
        public let comment: String

        public init(status: Status, comment: String) {
            self.status = status
            self.comment = comment
        }

        // Enums
        /// The status set by the moderator, overriding the status of the user account.
        public enum Status: Sendable, Codable, ATLexiconKnownValue {

            /// The status is assured.
            case assured

            /// The status is unknown.
            case reset

            /// The status is pending.
            case blocked

            /// A custom string value the object may contain.
            case customString(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .assured:
                        return "assured"
                    case .reset:
                        return "reset"
                    case .blocked:
                        return "blocked"
                    case .customString(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "assured":
                        self = .assured
                    case "reset":
                        self = .reset
                    case "blocked":
                        self = .blocked
                    default:
                        self = .customString(rawValue)
                }
            }
        }
    }

    /// A definition model for a revoke account credentials event.
    ///
    /// - Note: According to the AT Protocol specifications: "Account credentials revocation by moderators.
    /// Only works on DID subjects."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct RevokeAccountCredentialsEventDefinition: Sendable, Codable {

        /// Any comments for the moderator's revoke account credentials event. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Comment describing the reason for
        /// the revocation."
        public let comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }

    /// A definition model for an acknowledgement event.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventAcknowledgeDefinition: Sendable, Codable {

        /// Any comments for the moderator's acknowledge event. Optional.
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }

    /// A definition model for an acknowledgement event.
    ///
    /// - SeeAlso: This is based on the [tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventEscalateDefinition: Sendable, Codable {

        /// Any additional comments for escalating a report. Optional.
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }

    /// A definition model for a definition of a mute event.
    ///
    /// - Note: According to the AT Protocol specifications: "Mute incoming reports on a subject."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventMuteDefinition: Sendable, Codable {

        /// Any additional comments for the mute event. Optional.
        public var comment: String?

        /// The amount of time (in hours) that the moderator has put in for muting a user.
        ///
        /// - Note: According to the AT Protocol specifications: "Indicates how long the
        /// subject should remain muted."
        public let durationInHours: Int

        public init(comment: String? = nil, durationInHours: Int) {
            self.comment = comment
            self.durationInHours = durationInHours
        }
    }

    /// A definition model for an unmute event definition.
    ///
    /// - Note: According to the AT Protocol specifications: "Unmute action on a subject."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventUnmuteDefinition: Sendable, Codable {

        /// Any comments for the moderator's unmute event. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Describe reasoning behind
        /// the reversal."
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }

    /// A definition model for a mute reporter event.
    ///
    /// - Note: According to the AT Protocol specifications: "Mute incoming reports from
    /// an account."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventMuteReporterDefinition: Sendable, Codable {

        /// Any additional comments about the event. Optional.
        public let comment: String?

        /// Indicates how long the account should remain muted (in hours). Optional.
        ///
        /// If left empty, the account will remain muted permanently.
        ///
        /// - Note: According to the AT Protocol specifications: "Indicates how long the
        /// account should remain muted. Falsy value here means a permanent mute."
        public let durationInHours: Int?

        public init(comment: String? = nil, durationInHours: Int? = nil) {
            self.comment = comment
            self.durationInHours = durationInHours
        }
    }

    /// A definition model for an unmute reporter event.
    ///
    /// - Note: According to the AT Protocol specifications: "Unmute incoming reports
    /// from an account."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventUnmuteReporterDefinition: Sendable, Codable {

        /// Any additional comments about the event.
        ///
        /// - Note: According to the AT Protocol specifications: "Describe reasoning
        /// behind the reversal."
        public let comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }

    /// A definition model for an email event.
    ///
    /// - Note: According to the AT Protocol specifications: "Keep a log of outgoing email to a user."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventEmailDefinition: Sendable, Codable {

        /// The subject line of the email.
        ///
        /// - Note: According to the AT Protocol specifications: "The subject line of the email
        /// sent to the user."
        public let subjectLine: String

        /// The body of the email. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The content of the email
        /// sent to the user."
        public let content: String?

        /// Any additional comments about the email. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Additional comment about
        /// the outgoing comm."
        public let comment: String?

        /// An array of keywords and names of the policies violated.
        ///
        /// - Note: According to the AT Protocol specifications: "Names/Keywords of the policies that
        /// necessitated the email."
        public let policies: [String]?

        /// The Severity level (`sev`) of the violation. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Severity level of the violation.
        /// Normally 'sev-1' that adds strike on repeat offense."
        public let severityLevel: String?

        /// The total number of strikes to give to the user account. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Number of strikes to assign to the user
        /// for this violation. Normally 0 as an indicator of a warning and only added as a strike on a
        /// repeat offense."
        public let strikeCount: Int?

        /// The date and time the strike(s) will expire from the user account. Optional.
        ///
        /// If left empty, and a strike is given, the strike will stick to the user account indefinetly.
        ///
        /// - Note: According to the AT Protocol specifications: "When the strike should expire. If not
        /// provided, the strike never expires."
        public let strikeExpiresAt: Date?

        public init(subjectLine: String, content: String?, comment: String?, policies: [String]?, severityLevel: String?,
            strikeCount: Int?, strikeExpiresAt: Date?) {
            self.subjectLine = subjectLine
            self.content = content
            self.comment = comment
            self.policies = policies
            self.severityLevel = severityLevel
            self.strikeCount = strikeCount
            self.strikeExpiresAt = strikeExpiresAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.subjectLine = try container.decode(String.self, forKey: .subjectLine)
            self.content = try container.decodeIfPresent(String.self, forKey: .content)
            self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
            self.policies = try container.decodeIfPresent([String].self, forKey: .policies)
            self.severityLevel = try container.decodeIfPresent(String.self, forKey: .severityLevel)
            self.strikeCount = try container.decodeIfPresent(Int.self, forKey: .strikeCount)
            self.strikeExpiresAt = try container.decodeDateIfPresent(forKey: .strikeExpiresAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.subjectLine, forKey: .subjectLine)
            try container.encodeIfPresent(self.content, forKey: .content)
            try container.encodeIfPresent(self.comment, forKey: .comment)
            try container.truncatedEncodeIfPresent(self.policies, forKey: .policies, upToArrayLength: 5)
            try container.encodeIfPresent(self.severityLevel, forKey: .severityLevel)
            try container.encodeIfPresent(self.strikeCount, forKey: .strikeCount)
            try container.encodeDateIfPresent(self.strikeExpiresAt, forKey: .strikeExpiresAt)
        }

        enum CodingKeys: String, CodingKey {
            case subjectLine
            case content
            case comment
            case policies
            case severityLevel
            case strikeCount
            case strikeExpiresAt
        }
    }

    /// A definition model for a diversion event.
    ///
    /// - Note: According to the AT Protocol specifications: "Divert a record's blobs to a
    /// 3rd party service for further scanning/tagging"
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventDivertDefinition: Sendable, Codable {

        /// Any additional comments about the diversion.
        public let comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }

    /// A definition model for a tag event definition.
    ///
    /// - Note: According to the AT Protocol specifications: "Add/Remove a tag on a subject."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct EventTagDefinition: Sendable, Codable {

        /// An array of tags to be added to the user.
        ///
        /// If a tag in the array already exists on the user, then the tag will be ignored.
        ///
        /// - Note: According to the AT Protocol specifications: "Tags to be added to
        /// the subject. If already exists, won't be duplicated."
        public let add: [String]

        /// An array of tags to be removed from the user.
        ///
        /// If a tag in the array doesn't exist on the user, then the tag will be ignored.
        ///
        /// - Note: According to the AT Protocol specifications: "Tags to be removed to
        /// the subject. Ignores a tag If it doesn't exist, won't be duplicated."
        public let remove: [String]

        /// Any additional comments about the moderator's tag event.
        ///
        /// - Note: According to the AT Protocol specifications: "Additional comment about
        /// added/removed tags."
        public let comment: String?

        public init(add: [String], remove: [String], comment: String? = nil) {
            self.add = add
            self.remove = remove
            self.comment = comment
        }
    }

    /// A definition model for an account event definition.
    ///
    /// - Note: According to the AT Protocol specifications: "Logs account status related events on
    /// a repo subject. Normally captured by automod from the firehose and emitted to ozone for
    /// historical tracking."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct AccountEventDefinition: Sendable, Codable {

        /// A comment attached to the account event.
        public let comment: String?

        /// Determines if the account was active.
        public let isActive: Bool

        /// Indicates the account has a repository that can be retrieved from the host. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Indicates that the account has
        /// a repository which can be fetched from the host that emitted this event."
        public let status: Status?

        /// The date and time
        public let timestamp: Date

        public init(comment: String?, isActive: Bool, status: Status?, timestamp: Date) {
            self.comment = comment
            self.isActive = isActive
            self.status = status
            self.timestamp = timestamp
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
            self.isActive = try container.decode(Bool.self, forKey: .isActive)
            self.status = try container.decodeIfPresent(Status.self, forKey: .status)
            self.timestamp = try container.decodeDate(forKey: .timestamp)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            
            try container.encodeIfPresent(self.comment, forKey: .comment)
            try container.encode(self.isActive, forKey: .isActive)
            try container.encodeIfPresent(self.status, forKey: .status)
            try container.encodeDate(self.timestamp, forKey: .timestamp)
        }

        enum CodingKeys: String, CodingKey {
            case comment
            case isActive = "active"
            case status
            case timestamp
        }

        /// Indicates the account has a repository that can be retrieved from the host.
        public enum Status: Sendable, Codable, ATLexiconKnownValue {

            /// An unknown status.
            case unknown

            /// A deactivated status.
            case deactivated

            /// A deleted status.
            case deleted

            /// A takedown status.
            case takendown

            /// A suspended status.
            case suspended

            /// A tombstoned status.
            case tombstoned

            /// An unknown value that the object may contain.
            case unknownValue(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .unknown:
                        return "unknown"
                    case .deactivated:
                        return "deactivated"
                    case .deleted:
                        return "deleted"
                    case .takendown:
                        return "takendown"
                    case .suspended:
                        return "suspended"
                    case .tombstoned:
                        return "tombstoned"
                    case .unknownValue(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "unknown":
                        self = .unknown
                    case "deactivated":
                        self = .deactivated
                    case "deleted":
                        self = .deleted
                    case "takendown":
                        self = .takendown
                    case "suspended":
                        self = .suspended
                    case "tombstoned":
                        self = .tombstoned
                    default:
                        self = .unknownValue(rawValue)
                }
            }
        }
    }

    /// A definition model for a log identity related event on a repo subject.
    ///
    /// - Note: According to the AT Protocol specifications: "Logs identity related events on a
    /// repo subject. Normally captured by automod from the firehose and emitted to ozone for
    /// historical tracking."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct IdentityEventDefinition: Sendable, Codable {

        /// THe comment attached to the identity event. Optional.
        public let comment: String?

        /// The handle related to the event. Optional.
        public let handle: String?

        /// The host of the user account's Personal Data Server (PDS). Optional.
        public let pdsHost: String?

        /// Indicates whether the user account has been deleted. Optional.
        public let tombstone: Bool?

        /// The date and time of the log.
        public let timestamp: Date

        public init(comment: String? = nil, handle: String? = nil, pdsHost: String? = nil, tombstone: Bool? = nil, timestamp: Date) {
            self.comment = comment
            self.handle = handle
            self.pdsHost = pdsHost
            self.tombstone = tombstone
            self.timestamp = timestamp
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
            self.handle = try container.decodeIfPresent(String.self, forKey: .handle)
            self.pdsHost = try container.decodeIfPresent(String.self, forKey: .pdsHost)
            self.tombstone = try container.decodeIfPresent(Bool.self, forKey: .tombstone)
            self.timestamp = try container.decodeDate(forKey: .timestamp)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.comment, forKey: .comment)
            try container.encodeIfPresent(self.handle, forKey: .handle)
            try container.encodeIfPresent(self.pdsHost, forKey: .pdsHost)
            try container.encodeIfPresent(self.tombstone, forKey: .tombstone)
            try container.encodeDate(self.timestamp, forKey: .timestamp)
        }

        enum CodingKeys: CodingKey {
            case comment
            case handle
            case pdsHost
            case tombstone
            case timestamp
        }
    }

    /// A definition model for a log lifecycle event on a record subject
    ///
    /// Logs lifecycle event on a record subject. Normally captured by automod from the firehose and emitted to ozone for historical tracking.
    ///
    /// - Note: According to the AT Protocol specifications: "Logs lifecycle event on a
    /// record subject. Normally captured by automod from the firehose and emitted to ozone
    /// for historical tracking."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct RecordEventDefinition: Sendable, Codable {

        /// The comment attached to the event. Optional.
        public let comment: String?

        /// The type of operation that happened on the record.
        public let operation: Operation

        /// The CID hash of the event. Optional.
        public let cid: String?

        /// The date and time of the event.
        public let timestamp: Date

        public init(comment: String? = nil, operation: Operation, cid: String? = nil, timestamp: Date) {
            self.comment = comment
            self.operation = operation
            self.cid = cid
            self.timestamp = timestamp
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
            self.operation = try container.decode(Operation.self, forKey: .operation)
            self.cid = try container.decodeIfPresent(String.self, forKey: .cid)
            self.timestamp = try container.decodeDate(forKey: .timestamp)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.comment, forKey: .comment)
            try container.encode(self.operation, forKey: .operation)
            try container.encodeIfPresent(self.cid, forKey: .cid)
            try container.encodeDate(self.timestamp, forKey: .timestamp)
        }

        enum CodingKeys: String, CodingKey {
            case comment
            case operation = "op"
            case cid
            case timestamp
        }

        /// The type of operation that happened on the record.
        public enum Operation: String, Sendable, Codable {

            /// Indicates a "created" operation occurred.
            case created

            /// Indicates an "updated" operation occurred.
            case updated

            /// Indicates a "deleted" operation occurred.
            case deleted
        }
    }

    /// A definition model for logging a scheduled takedown action for a user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Logs a scheduled takedown action for
    /// an account."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct ScheduleTakedownEventDefinition: Sendable, Codable {

        /// The comment attached to the event. Optional.
        public let comment: String?

        /// The date and time the takedown action was executed. Optional.
        public let executeAt: Date?

        /// The date and time when the takedown action may begin. Optional.
        public let executeAfter: Date?

        /// The date and time by which the takedown action must be completed. Optional.
        public let executeUntil: Date?

        public init(comment: String?, executeAt: Date?, executeAfter: Date?, executeUntil: Date?) {
            self.comment = comment
            self.executeAt = executeAt
            self.executeAfter = executeAfter
            self.executeUntil = executeUntil
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.comment = try container.decodeIfPresent(String.self, forKey: .comment)
            self.executeAt = try container.decodeDateIfPresent(forKey: .executeAt)
            self.executeAfter = try container.decodeDateIfPresent(forKey: .executeAfter)
            self.executeUntil = try container.decodeDateIfPresent(forKey: .executeUntil)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.comment, forKey: .comment)
            try container.encodeDateIfPresent(self.executeAt, forKey: .executeAt)
            try container.encodeDateIfPresent(self.executeAfter, forKey: .executeAfter)
            try container.encodeDateIfPresent(self.executeUntil, forKey: .executeUntil)
        }

        enum CodingKeys: CodingKey {
            case comment
            case executeAt
            case executeAfter
            case executeUntil
        }
    }

    /// A definition model for logging a scheduled takedown cancellation.
    ///
    /// - Note: According to the AT Protocol specifications: "Logs cancellation of a scheduled takedown
    /// action for an account."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct CancelScheduledTakedownEventDefinition: Sendable, Codable {

        /// The comment attached to the event. Optional.
        public let comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }

    }

    /// A definition model for a repository view.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct RepositoryViewDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the usre account.
        public let actorDID: String

        /// The handle of the user.
        public let handle: String

        /// The email of the user. Optional.
        public let email: String?

        /// The related records of the user.
        public let relatedRecords: [UnknownType]

        /// The date and time the user was indexed.
        public let indexedAt: Date

        /// The moderation status of the user.
        public let moderation: ToolsOzoneLexicon.Moderation.ModerationDefinition

        /// The invite code used by the user to sign up. Optional.
        public let invitedBy: ComAtprotoLexicon.Server.InviteCodeDefinition?

        /// Indicates whether the invite codes held by the user are diabled. Optional.
        public let areInvitesDisabled: Bool?

        /// The note of the invite. Optional.
        public let inviteNote: String?

        /// The date and time a status has been deactivated.
        public let deactivatedAt: Date?

        /// An array of threat signatures of the repository view. Optional.
        public let threatSignatures: [ComAtprotoLexicon.Admin.ThreatSignatureDefinition]?

        public init(actorDID: String, handle: String, email: String? = nil, relatedRecords: [UnknownType], indexedAt: Date,
                    moderation: ToolsOzoneLexicon.Moderation.ModerationDefinition, invitedBy: ComAtprotoLexicon.Server.InviteCodeDefinition? = nil,
                    areInvitesDisabled: Bool? = nil, inviteNote: String? = nil, deactivatedAt: Date? = nil,
                    threatSignatures: [ComAtprotoLexicon.Admin.ThreatSignatureDefinition]?) {
            self.actorDID = actorDID
            self.handle = handle
            self.email = email
            self.relatedRecords = relatedRecords
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.invitedBy = invitedBy
            self.areInvitesDisabled = areInvitesDisabled
            self.inviteNote = inviteNote
            self.deactivatedAt = deactivatedAt
            self.threatSignatures = threatSignatures
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.actorDID = try container.decode(String.self, forKey: .actorDID)
            self.handle = try container.decode(String.self, forKey: .handle)
            self.email = try container.decodeIfPresent(String.self, forKey: .email)
            self.relatedRecords = try container.decode([UnknownType].self, forKey: .relatedRecords)
            self.indexedAt = try container.decodeDate(forKey: .indexedAt)
            self.moderation = try container.decode(ToolsOzoneLexicon.Moderation.ModerationDefinition.self, forKey: .moderation)
            self.invitedBy = try container.decodeIfPresent(ComAtprotoLexicon.Server.InviteCodeDefinition.self, forKey: .invitedBy)
            self.areInvitesDisabled = try container.decodeIfPresent(Bool.self, forKey: .areInvitesDisabled)
            self.inviteNote = try container.decodeIfPresent(String.self, forKey: .inviteNote)
            self.deactivatedAt = try container.decodeDateIfPresent(forKey: .deactivatedAt)
            self.threatSignatures = try container.decodeIfPresent([ComAtprotoLexicon.Admin.ThreatSignatureDefinition].self, forKey: .threatSignatures)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.actorDID, forKey: .actorDID)
            try container.encode(self.handle, forKey: .handle)
            try container.encodeIfPresent(self.email, forKey: .email)
            try container.encode(self.relatedRecords, forKey: .relatedRecords)
            try container.encodeDate(self.indexedAt, forKey: .indexedAt)
            try container.encode(self.moderation, forKey: .moderation)
            try container.encodeIfPresent(self.invitedBy, forKey: .invitedBy)
            try container.encodeIfPresent(self.areInvitesDisabled, forKey: .areInvitesDisabled)
            try container.encodeIfPresent(self.inviteNote, forKey: .inviteNote)
            try container.encodeDateIfPresent(self.deactivatedAt, forKey: .deactivatedAt)
            try container.encodeIfPresent(self.threatSignatures, forKey: .threatSignatures)
        }

        enum CodingKeys: String, CodingKey {
            case actorDID = "did"
            case handle
            case email
            case relatedRecords
            case indexedAt
            case moderation
            case invitedBy
            case areInvitesDisabled = "invitesDisabled"
            case inviteNote
            case deactivatedAt
            case threatSignatures
        }
    }

    /// A definition model for a detailed repository view.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct RepositoryViewDetailDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the user.
        public let actorDID: String

        /// The handle of the user.
        public let handle: String

        /// The email of the user. Optional.
        public let email: String?

        /// The user's related records.
        public let relatedRecords: [UnknownType]

        /// The date and time the user was last indexed.
        public let indexedAt: Date

        /// The detailed moderation status of the user.
        public let moderation: ToolsOzoneLexicon.Moderation.ModerationDetailDefinition

        /// An array of labels associated with the user. Optional.
        public let labels: [ComAtprotoLexicon.Label.LabelDefinition]?

        /// The invite code used by the user to sign up. Optional.
        public let invitedBy: ComAtprotoLexicon.Server.InviteCodeDefinition?

        /// An array of invite codes held by the user. Optional.
        public let invites: [ComAtprotoLexicon.Server.InviteCodeDefinition]?

        /// Indicates whether the invite codes held by the user are diabled. Optional.
        public let areInvitesDisabled: Bool?

        /// The note of the invite. Optional.
        public let inviteNote: String?

        /// The date and time the email of the user was confirmed. Optional.
        public let emailConfirmedAt: Date?

        /// The date and time a status has been deactivated.
        public let deactivatedAt: Date?

        /// An array of threat signatures of the repository view. Optional.
        public let threatSignatures: [ComAtprotoLexicon.Admin.ThreatSignatureDefinition]?

        public init(actorDID: String, handle: String, email: String? = nil, relatedRecords: [UnknownType], indexedAt: Date,
                    moderation: ToolsOzoneLexicon.Moderation.ModerationDetailDefinition, labels: [ComAtprotoLexicon.Label.LabelDefinition]? = nil,
                    invitedBy: ComAtprotoLexicon.Server.InviteCodeDefinition?, invites: [ComAtprotoLexicon.Server.InviteCodeDefinition]? = nil,
                    areInvitesDisabled: Bool? = nil, inviteNote: String? = nil, emailConfirmedAt: Date? = nil, deactivatedAt: Date? = nil,
                    threatSignatures: [ComAtprotoLexicon.Admin.ThreatSignatureDefinition]?) {
            self.actorDID = actorDID
            self.handle = handle
            self.email = email
            self.relatedRecords = relatedRecords
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.labels = labels
            self.invitedBy = invitedBy
            self.invites = invites
            self.areInvitesDisabled = areInvitesDisabled
            self.inviteNote = inviteNote
            self.emailConfirmedAt = emailConfirmedAt
            self.deactivatedAt = deactivatedAt
            self.threatSignatures = threatSignatures
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.actorDID = try container.decode(String.self, forKey: .actorDID)
            self.handle = try container.decode(String.self, forKey: .handle)
            self.email = try container.decodeIfPresent(String.self, forKey: .email)
            self.relatedRecords = try container.decode([UnknownType].self, forKey: .relatedRecords)
            self.indexedAt = try container.decodeDate(forKey: .indexedAt)
            self.moderation = try container.decode(ToolsOzoneLexicon.Moderation.ModerationDetailDefinition.self, forKey: .moderation)
            self.labels = try container.decodeIfPresent([ComAtprotoLexicon.Label.LabelDefinition].self, forKey: .labels)
            self.invitedBy = try container.decodeIfPresent(ComAtprotoLexicon.Server.InviteCodeDefinition.self, forKey: .invitedBy)
            self.invites = try container.decodeIfPresent([ComAtprotoLexicon.Server.InviteCodeDefinition].self,forKey: .invites)
            self.areInvitesDisabled = try container.decodeIfPresent(Bool.self, forKey: .areInvitesDisabled)
            self.inviteNote = try container.decodeIfPresent(String.self, forKey: .inviteNote)
            self.emailConfirmedAt = try container.decodeDateIfPresent(forKey: .emailConfirmedAt)
            self.deactivatedAt = try container.decodeDateIfPresent(forKey: .deactivatedAt)
            self.threatSignatures = try container.decodeIfPresent([ComAtprotoLexicon.Admin.ThreatSignatureDefinition].self, forKey: .threatSignatures)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.actorDID, forKey: .actorDID)
            try container.encode(self.handle, forKey: .handle)
            try container.encodeIfPresent(self.email, forKey: .email)
            try container.encode(self.relatedRecords, forKey: .relatedRecords)
            try container.encodeDate(self.indexedAt, forKey: .indexedAt)
            try container.encode(self.moderation, forKey: .moderation)
            try container.encodeIfPresent(self.labels, forKey: .labels)
            try container.encodeIfPresent(self.invitedBy, forKey: .invitedBy)
            try container.encodeIfPresent(self.invites, forKey: .invites)
            try container.encodeIfPresent(self.areInvitesDisabled, forKey: .areInvitesDisabled)
            try container.encodeIfPresent(self.inviteNote, forKey: .inviteNote)
            try container.encodeDateIfPresent(self.emailConfirmedAt, forKey: .emailConfirmedAt)
            try container.encodeDateIfPresent(self.deactivatedAt, forKey: .deactivatedAt)
            try container.encodeIfPresent(self.threatSignatures, forKey: .threatSignatures)
        }

        enum CodingKeys: String, CodingKey {
            case actorDID = "did"
            case handle
            case email
            case relatedRecords
            case indexedAt
            case moderation
            case labels
            case invitedBy
            case invites
            case areInvitesDisabled = "invitesDisabled"
            case inviteNote
            case emailConfirmedAt
            case deactivatedAt
            case threatSignatures
        }
    }

    /// A definition model for a respository view that may not have been found.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct RepositoryViewNotFoundDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the repository.
        public let repositoryDID: String

        enum CodingKeys: String, CodingKey {
            case repositoryDID = "did"
        }
    }

    /// A definition model for a record view.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct RecordViewDefinition: Sendable, Codable {

        /// The URI of the record.
        public let recordURI: String

        /// The CID hash of the record.
        public let recordCID: String

        /// The value of the record.
        public let value: UnknownType

        /// An array of CID hashes for blobs.
        public let blobCIDs: [String]

        /// The date and time the record is indexed.
        public let indexedAt: Date

        /// The status of the subject.
        ///
        /// - Important: The item associated with this property is undocumented in the AT Protocol specifications. The documentation here is based on:\
        ///   \* **For items with some inferable context from property names or references**: its best interpretation, though not with full certainty.\
        ///   \* **For items without enough context for even an educated guess**: a direct acknowledgment of their undocumented status.\
        ///   \
        ///   Clarifications from Bluesky are needed in order to fully understand this item.
        public let moderation: ToolsOzoneLexicon.Moderation.ModerationDefinition

        /// The repository view of the record.
        ///
        /// - Important: The item associated with this property is undocumented in the AT Protocol specifications. The documentation here is based on:\
        ///   \* **For items with some inferable context from property names or references**: its best interpretation, though not with full certainty.\
        ///   \* **For items without enough context for even an educated guess**: a direct acknowledgment of their undocumented status.\
        ///   \
        ///   Clarifications from Bluesky are needed in order to fully understand this item.
        public let repository: ToolsOzoneLexicon.Moderation.RepositoryViewDefinition

        public init(recordURI: String, recordCID: String, value: UnknownType, blobCIDs: [String], indexedAt: Date,
                    moderation: ToolsOzoneLexicon.Moderation.ModerationDefinition, repository: ToolsOzoneLexicon.Moderation.RepositoryViewDefinition) {
            self.recordURI = recordURI
            self.recordCID = recordCID
            self.value = value
            self.blobCIDs = blobCIDs
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.repository = repository
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.recordURI = try container.decode(String.self, forKey: .recordURI)
            self.recordCID = try container.decode(String.self, forKey: .recordCID)
            self.value = try container.decode(UnknownType.self, forKey: .value)
            self.blobCIDs = try container.decode([String].self, forKey: .blobCIDs)
            self.indexedAt = try container.decodeDate(forKey: .indexedAt)
            self.moderation = try container.decode(ToolsOzoneLexicon.Moderation.ModerationDefinition.self, forKey: .moderation)
            self.repository = try container.decode(ToolsOzoneLexicon.Moderation.RepositoryViewDefinition.self, forKey: .repository)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.recordURI, forKey: .recordURI)
            try container.encode(self.recordCID, forKey: .recordCID)
            try container.encode(self.value, forKey: .value)
            try container.encode(self.blobCIDs, forKey: .blobCIDs)
            try container.encodeDate(self.indexedAt, forKey: .indexedAt)
            try container.encode(self.moderation, forKey: .moderation)
            try container.encode(self.repository, forKey: .repository)
        }

        enum CodingKeys: String, CodingKey {
            case recordURI = "uri"
            case recordCID = "cid"
            case value
            case blobCIDs = "blobCids"
            case indexedAt
            case moderation
            case repository = "repo"
        }
    }

    /// A definition model for a detailed view of a record.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct RecordViewDetailDefinition: Sendable, Codable {

        /// The URI of a record.
        public let recordURI: String

        /// The CID hash of the record.
        public let recordCID: String

        /// The value of the record view.
        public let value: UnknownType

        /// An array of CID hashes for blobs.
        public let blobCIDs: [ToolsOzoneLexicon.Moderation.BlobViewDefinition]

        /// An array of labels attached to the record. Optional.
        public let labels: [ComAtprotoLexicon.Label.LabelDefinition]?

        /// The date and time the record is indexed.
        public let indexedAt: Date

        /// The repository view of the record.
        ///
        /// - Important: The item associated with this property is undocumented in the AT Protocol specifications. The documentation here is based on:\
        ///   \* **For items with some inferable context from property names or references**: its best interpretation, though not with full certainty.\
        ///   \* **For items without enough context for even an educated guess**: a direct acknowledgment of their undocumented status.\
        ///   \
        ///   Clarifications from Bluesky are needed in order to fully understand this item.
        public let moderation: ToolsOzoneLexicon.Moderation.ModerationDetailDefinition

        /// The repository view of the record.
        ///
        /// - Important: The item associated with this property is undocumented in the AT Protocol specifications. The documentation here is based on:\
        ///   \* **For items with some inferable context from property names or references**: its best interpretation, though not with full certainty.\
        ///   \* **For items without enough context for even an educated guess**: a direct acknowledgment of their undocumented status.\
        ///   \
        ///   Clarifications from Bluesky are needed in order to fully understand this item.
        public let repository: ToolsOzoneLexicon.Moderation.RepositoryViewDefinition

        public init(recordURI: String, recordCID: String, value: UnknownType, blobCIDs: [ToolsOzoneLexicon.Moderation.BlobViewDefinition],
                    labels: [ComAtprotoLexicon.Label.LabelDefinition]?, indexedAt: Date, moderation: ToolsOzoneLexicon.Moderation.ModerationDetailDefinition,
                    repository: ToolsOzoneLexicon.Moderation.RepositoryViewDefinition) {
            self.recordURI = recordURI
            self.recordCID = recordCID
            self.value = value
            self.blobCIDs = blobCIDs
            self.labels = labels
            self.indexedAt = indexedAt
            self.moderation = moderation
            self.repository = repository
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.recordURI = try container.decode(String.self, forKey: .recordURI)
            self.recordCID = try container.decode(String.self, forKey: .recordCID)
            self.value = try container.decode(UnknownType.self, forKey: .value)
            self.blobCIDs = try container.decode([ToolsOzoneLexicon.Moderation.BlobViewDefinition].self, forKey: .blobCIDs)
            self.labels = try container.decodeIfPresent([ComAtprotoLexicon.Label.LabelDefinition].self, forKey: .labels)
            self.indexedAt = try container.decodeDate(forKey: .indexedAt)
            self.moderation = try container.decode(ToolsOzoneLexicon.Moderation.ModerationDetailDefinition.self, forKey: .moderation)
            self.repository = try container.decode(ToolsOzoneLexicon.Moderation.RepositoryViewDefinition.self, forKey: .repository)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.recordURI, forKey: .recordURI)
            try container.encode(self.recordCID, forKey: .recordCID)
            try container.encode(self.value, forKey: .value)
            try container.encode(self.blobCIDs, forKey: .blobCIDs)
            try container.encodeIfPresent(self.labels, forKey: .labels)
            try container.encodeDate(self.indexedAt, forKey: .indexedAt)
            try container.encode(self.moderation, forKey: .moderation)
            try container.encode(self.repository, forKey: .repository)
        }

        enum CodingKeys: String, CodingKey {
            case recordURI = "uri"
            case recordCID = "cid"
            case value
            case blobCIDs = "blobs"
            case labels
            case indexedAt
            case moderation
            case repository = "repo"
        }
    }

    /// A definition model for a record that may not have been found.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct RecordViewNotFoundDefinition: Sendable, Codable {

        /// The URI of the record.
        public let recordURI: String

        enum CodingKeys: String, CodingKey {
            case recordURI = "uri"
        }
    }

    /// A definition model for moderation.
    ///
    /// - Important: The item associated with this struct is undocumented in the AT Protocol specifications. The documentation here is based on:\
    ///   \* **For items with some inferable context from property names or references**: its best interpretation, though not with full certainty.\
    ///   \* **For items without enough context for even an educated guess**: a direct acknowledgment of their undocumented status.\
    ///   \
    ///   Clarifications from Bluesky are needed in order to fully understand this item.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct ModerationDefinition: Sendable, Codable {

        /// The status of the subject. Optional.
        ///
        /// - Important: The item associated with this property is undocumented in the AT Protocol specifications. The documentation here is based on:\
        ///   \* **For items with some inferable context from property names or references**: its best interpretation, though not with full certainty.\
        ///   \* **For items without enough context for even an educated guess**: a direct acknowledgment of their undocumented status.\
        ///   \
        ///   Clarifications from Bluesky are needed in order to fully understand this item.
        public let subjectStatus: ToolsOzoneLexicon.Moderation.SubjectStatusViewDefinition?
    }

    /// A definition model for a detailed moderation.
    ///
    /// - Important: The item associated with this struct is undocumented in the AT Protocol specifications. The documentation here is based on:\
    ///   \* **For items with some inferable context from property names or references**: its best interpretation, though not with full certainty.\
    ///   \* **For items without enough context for even an educated guess**: a direct acknowledgment of their undocumented status.\
    ///   \
    ///   Clarifications from Bluesky are needed in order to fully understand this item.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct ModerationDetailDefinition: Sendable, Codable {

        /// The status of the subject. Optional.
        ///
        /// - Important: The item associated with this property is undocumented in the AT Protocol specifications. The documentation here is based on:\
        ///   \* **For items with some inferable context from property names or references**: its best interpretation, though not with full certainty.\
        ///   \* **For items without enough context for even an educated guess**: a direct acknowledgment of their undocumented status.\
        ///   \
        ///   Clarifications from Bluesky are needed in order to fully understand this item.
        public var subjectStatus: ToolsOzoneLexicon.Moderation.SubjectStatusViewDefinition?
    }

    /// A definition model for a blob view.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct BlobViewDefinition: Sendable, Codable {

        /// The CID hash of the blob.
        public let cid: String

        /// The MIME type of the blob.
        public let mimeType: String

        /// The size of the blob. Written in bytes.
        public let size: Int

        /// The date and time the blob was created.
        public let createdAt: Date

        /// The type of media in the blob. Optional.
        public let details: DetailsUnion?

        /// The status of the subject. Optional.
        public let moderation: ToolsOzoneLexicon.Moderation.ModerationDefinition?

        public init(cid: String, mimeType: String, size: Int, createdAt: Date, details: DetailsUnion?,
                    moderation: ToolsOzoneLexicon.Moderation.ModerationDefinition?) {
            self.cid = cid
            self.mimeType = mimeType
            self.size = size
            self.createdAt = createdAt
            self.details = details
            self.moderation = moderation
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.cid = try container.decode(String.self, forKey: .cid)
            self.mimeType = try container.decode(String.self, forKey: .mimeType)
            self.size = try container.decode(Int.self, forKey: .size)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.details = try container.decodeIfPresent(DetailsUnion.self, forKey: .details)
            self.moderation = try container.decodeIfPresent(ToolsOzoneLexicon.Moderation.ModerationDefinition.self, forKey: .moderation)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.cid, forKey: .cid)
            try container.encode(self.mimeType, forKey: .mimeType)
            try container.encode(self.size, forKey: .size)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
            try container.encodeIfPresent(self.details, forKey: .details)
            try container.encodeIfPresent(self.moderation, forKey: .moderation)
        }

        enum CodingKeys: String, CodingKey {
            case cid
            case mimeType
            case size
            case createdAt
            case details
            case moderation
        }

        // Unions
        /// The type of media in the blob.
        public enum DetailsUnion: ATUnionProtocol {

            /// The details for an image.
            case imageDetails(ToolsOzoneLexicon.Moderation.ImageDetailsDefinition)

            /// The details for a video.
            case videoDetails(ToolsOzoneLexicon.Moderation.VideoDetailsDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "tools.ozone.moderation.defs#imageDetails":
                        self = .imageDetails(try ToolsOzoneLexicon.Moderation.ImageDetailsDefinition(from: decoder))
                    case "tools.ozone.moderation.defs#videoDetails":
                        self = .videoDetails(try ToolsOzoneLexicon.Moderation.VideoDetailsDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)

                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .imageDetails(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#imageDetails", forKey: .type)
                        try value.encode(to: encoder)
                    case .videoDetails(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("tools.ozone.moderation.defs#videoDetails", forKey: .type)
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

    /// A definition model for details for an image.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct ImageDetailsDefinition: Sendable, Codable {

        /// The width of the image.
        public let width: Int

        /// The height of the image.
        public let height: Int
    }

    /// A definition model for details for a video.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct VideoDetailsDefinition: Sendable, Codable {

        /// The width of the video.
        public let width: Int

        /// The height of the video.
        public let height: Int

        /// The duration of the video.
        public let length: Int
    }

    /// A definition model for account hosting.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct AccountHostingDefinition: Sendable, Codable {

        /// The status of the account host.
        public let status: Status

        /// The date and time the account host has been updated. Optional.
        public let updatedAt: Date?

        /// The date and time the account host has been created. Optional.
        public let createdAt: Date?

        /// The date and time the account host has been deleted. Optional.
        public let deletedAt: Date?

        /// The date and time the account host has been deactivated. Optional.
        public let deactivatedAt: Date?

        /// The date and time the account host has been reactivated. Optional.
        public let reactivatedAt: Date?

        /// The status of the account host.
        public enum Status: Sendable, Codable, ATLexiconKnownValue {

            /// Indicates the account host has been taken down.
            case takendown

            /// Indicates the account host has been suspended.
            case suspended

            /// Indicates the account host has been deleted.
            case deleted

            /// Indicates the account host has been deactivated.
            case deactivated

            /// Indicates there is no known state for this account host.
            case unknown

            /// An unknown value that the object may contain.
            case unknownValue(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .takendown:
                        return "takendown"
                    case .suspended:
                        return "suspended"
                    case .deleted:
                        return "deleted"
                    case .deactivated:
                        return "deactivated"
                    case .unknown:
                        return "unknown"
                    case .unknownValue(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "takendown":
                        self = .takendown
                    case "suspended":
                        self = .suspended
                    case "deleted":
                        self = .deleted
                    case "deactivated":
                        self = .deactivated
                    case "unknown":
                        self = .unknown
                    default:
                        self = .unknownValue(rawValue)
                }
            }
        }
    }

    /// A definition model for record hosting.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct RecordHostingDefinition: Sendable, Codable {

        /// The status of the record host.
        public let status: Status

        /// The date and time the record host has been updated. Optional.
        public let updatedAt: Date?

        /// The date and time the record host has been created. Optional.
        public let createdAt: Date?

        /// The date and time the record host has been deleted. Optional.
        public let deletedAt: Date?

        /// The status of the record host.
        public enum Status: Sendable, Codable, ATLexiconKnownValue {

            /// Indicates the record host has been deleted.
            case deleted

            /// Indicates there is no known state for this record host.
            case unknown

            /// An unknown value that the object may contain.
            case unknownValue(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .deleted:
                        return "deleted"
                    case .unknown:
                        return "unknown"
                    case .unknownValue(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "deleted":
                        self = .deleted
                    case "unknown":
                        self = .unknown
                    default:
                        self = .unknownValue(rawValue)
                }
            }
        }
    }

    /// A definition model for the reporter's statistics.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct ReporterStatsDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the reporter.
        public let did: String

        /// The number of reports made by the user on accounts.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of reports made
        /// by the user on accounts."
        public let accountReportCount: Int

        /// The number of reports made by the user.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of reports made
        /// by the user on records."
        public let recordReportCount: Int

        /// The number of accounts reported by the user.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of accounts
        /// reported by the user."
        public let reportedAccountCount: Int

        /// The number of records reported by the user.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of records
        /// reported by the user."
        public let reportedRecordCount: Int

        /// The number of accounts taken down due to user reports.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of accounts
        /// taken down as a result of the user's reports."
        public let takendownAccountCount: Int

        /// The number of records taken down due to user reports.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of records
        /// taken down as a result of the user's reports."
        public let takendownRecordCount: Int

        /// The number of accounts labeled by the user’s reports.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of accounts
        /// labeled as a result of the user's reports."
        public let labeledAccountCount: Int

        /// The number of records labeled based on user reports.
        ///
        /// - Note: According to the AT Protocol specifications: "The total number of records
        /// labeled as a result of the user's reports."
        public let labeledRecordCount: Int
    }

    /// A definition model for moderation tool information that can trace the source of an action.
    ///
    /// - Note: According to the AT Protocol specifications: "Moderation tool information for tracing the
    /// source of the action."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct ModToolDefinition: Sendable, Codable {

        /// The moderation tool's name.
        ///
        /// - Note: According to the AT Protocol specifications: "Name/identifier of the source
        /// (e.g., 'automod', 'ozone/workspace')."
        public let name: String

        /// Any additional metadata about the moderation tool. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Additional arbitrary metadata about
        /// the source."
        public let meta: UnknownType?

        public init(name: String, meta: UnknownType? = nil) {
            self.name = name
            self.meta = meta
        }
    }

    /// A definition for a moderation timeline event representing a PLC create operation.
    ///
    /// - Note: According to the AT Protocol specifications: "Moderation event timeline event for a PLC
    /// create operation."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public static let timelineEventPLCCreateTokenDefinition: String = "tools.ozone.moderation.defs#timelineEventPlcCreate"

    /// A definition for a moderation timeline event representing a generic PLC create operation.
    ///
    /// - Note: According to the AT Protocol specifications: "Moderation event timeline event for generic
    /// PLC operation."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public static let timelineEventPLCOperationTokenDefinition: String = "tools.ozone.moderation.defs#timelineEventPlcOperation"

    /// A definition for a moderation timeline event representing a tombstone PLC create operation.
    ///
    /// - Note: According to the AT Protocol specifications: "Moderation event timeline event for a PLC
    /// tombstone operation."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public static let timelineEventPLCTombstoneTokenDefinition: String = "tools.ozone.moderation.defs#timelineEventPlcTombstone"

    /// A definition model for a scheduled moderation action view.
    ///
    /// - Note: According to the AT Protocol specifications: "View of a scheduled moderation action."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.moderation.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/moderation/defs.json
    public struct ScheduledActionViewDefinition: Sendable, Codable {

        /// The ID number of the scheduled action.
        ///
        /// - Note: According to the AT Protocol specifications: "Auto-incrementing row ID."
        public let id: Int

        /// The type of action that needs to be executed.
        ///
        /// - Note: According to the AT Protocol specifications: "Type of action to be executed."
        public let action: String

        /// Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Serialized event object that will be
        /// propagated to the event when performed."
        public let eventData: UnknownType?

        /// The decentralized identifier (DID) of the user account to perform this action to.
        ///
        /// - Note: According to the AT Protocol specifications: "Subject DID for the action."
        public let did: String

        /// The date and time to excute this action. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Exact time to execute the action."
        public let executeAt: Date?

        /// The date and time of the earliest time to execute the action. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Earliest time to execute the action (for
        /// randomized scheduling)."
        public let executeAfter: Date?

        /// The date and time of the latest time to execute the action. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Latest time to execute the action (for
        /// randomized scheduling)."
        public let executeUntil: Date?

        /// Determines whether the execution time should be randomized between `executeAfter`
        /// and `executeUntil`. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Whether execution time should be
        /// randomized within the specified range."
        public let shouldRandomizeExecution: Bool?

        /// The decentralized identifier (DID) of the user account that created the scheduled action.
        ///
        /// - Note: According to the AT Protocol specifications: "DID of the user who created this
        /// scheduled action."
        public let createdBy: String

        /// The date and time of when the scheduled action was created.
        ///
        /// - Note: According to the AT Protocol specifications: "When the scheduled action was created."
        public let createdAt: Date

        /// The date and time of when the scheduled action was updated. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "When the scheduled action was last updated."
        public let updatedAt: Date?

        /// The current status of the scheduled action.
        ///
        /// - Note: According to the AT Protocol specifications: "Current status of the scheduled action."
        public let status: Status

        /// The date and time when the action last attempted to be executed.  Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "When the action was last attempted to be executed."
        public let lastExecutedAt: Date?

        /// The reason for the failed execution. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Reason for the last execution failure."
        public let lastFailureReason: String?

        /// The moderatior ID event associated with the successful execution. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "ID of the moderation event created when
        /// action was successfully executed."
        public let executionEventID: Int?

        public init(id: Int, action: String, eventData: UnknownType?, did: String, executeAt: Date?, executeAfter: Date?,
            executeUntil: Date?, shouldRandomizeExecution: Bool?, createdBy: String, createdAt: Date, updatedAt: Date?,
            status: Status, lastExecutedAt: Date?, lastFailureReason: String?, executionEventID: Int?) {
            self.id = id
            self.action = action
            self.eventData = eventData
            self.did = did
            self.executeAt = executeAt
            self.executeAfter = executeAfter
            self.executeUntil = executeUntil
            self.shouldRandomizeExecution = shouldRandomizeExecution
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.status = status
            self.lastExecutedAt = lastExecutedAt
            self.lastFailureReason = lastFailureReason
            self.executionEventID = executionEventID
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.id = try container.decode(Int.self, forKey: .id)
            self.action = try container.decode(String.self, forKey: .action)
            self.eventData = try container.decodeIfPresent(UnknownType.self, forKey: .eventData)
            self.did = try container.decode(String.self, forKey: .did)
            self.executeAt = try container.decodeDateIfPresent(forKey: .executeAt)
            self.executeAfter = try container.decodeDateIfPresent(forKey: .executeAfter)
            self.executeUntil = try container.decodeDateIfPresent(forKey: .executeUntil)
            self.shouldRandomizeExecution = try container.decodeIfPresent(Bool.self, forKey: .shouldRandomizeExecution)
            self.createdBy = try container.decode(String.self, forKey: .createdBy)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.updatedAt = try container.decodeDateIfPresent(forKey: .updatedAt)
            self.status = try container.decode(Status.self, forKey: .status)
            self.lastExecutedAt = try container.decodeDateIfPresent(forKey: .lastExecutedAt)
            self.lastFailureReason = try container.decodeIfPresent(String.self, forKey: .lastFailureReason)
            self.executionEventID = try container.decodeIfPresent(Int.self, forKey: .executionEventID)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.id, forKey: .id)
            try container.encode(self.action, forKey: .action)
            try container.encodeIfPresent(self.eventData, forKey: .eventData)
            try container.encode(self.did, forKey: .did)
            try container.encodeDateIfPresent(self.executeAt, forKey: .executeAt)
            try container.encodeDateIfPresent(self.executeAfter, forKey: .executeAfter)
            try container.encodeDateIfPresent(self.executeUntil, forKey: .executeUntil)
            try container.encode(self.shouldRandomizeExecution, forKey: .shouldRandomizeExecution)
            try container.encode(self.createdBy, forKey: .createdBy)
            try container.encodeDateIfPresent(self.createdAt, forKey: .createdAt)
            try container.encodeDateIfPresent(self.updatedAt, forKey: .updatedAt)
            try container.encode(self.status, forKey: .status)
            try container.encodeDateIfPresent(self.lastExecutedAt, forKey: .lastExecutedAt)
            try container.encodeIfPresent(self.lastFailureReason, forKey: .lastFailureReason)
            try container.encodeIfPresent(self.executionEventID, forKey: .executionEventID)
        }

        enum CodingKeys: String, CodingKey {
            case id
            case action
            case eventData
            case did
            case executeAt
            case executeAfter
            case executeUntil
            case shouldRandomizeExecution = "randomizeExecution"
            case createdBy
            case createdAt
            case updatedAt
            case status
            case lastExecutedAt
            case lastFailureReason
            case executionEventID
        }

        // Enums
        /// The current status of the scheduled action.
        public enum Status: String, Sendable, Codable, Equatable {

            /// The scheduled action is currently pending.
            case pending

            /// The scheduled action has been successfully executed.
            case executed

            /// The scheduled action has been cancelled.
            case cancelled

            /// The scheduled action failed to be executed.
            case failed
        }
    }
}
