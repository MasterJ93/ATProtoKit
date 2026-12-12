//
//  ToolsOzoneInboxAppealActionedSubject.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// A definition model for appealing a moderation action.
    ///
    /// - Note: According to the AT Protocol specifications: "Appeal a moderation action affecting
    /// the user's account or content."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.appealActionedSubject`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/appealActionedSubject.json
    public struct AppealActionedSubject: Sendable, Codable {

        /// A reference to the moderation action being appealed.
        public struct ActionReference: Sendable, Codable {

            /// The identifier of the lexicon.
            ///
            /// - Warning: The value must not change.
            public let type: String = "tools.ozone.inbox.appealActionedSubject#actionRef"

            /// The ID of the moderation action being appealed.
            ///
            /// - Note: According to the AT Protocol specifications: "ID of the moderation action
            /// being appealed, available via actions in mod inbox."
            public let id: Int

            public init(id: Int) {
                self.id = id
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.id = try container.decode(Int.self, forKey: .id)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.type, forKey: .type)
                try container.encode(self.id, forKey: .id)
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
                case id
            }
        }

        /// A reference to the label being appealed.
        public struct LabelReference: Sendable, Codable {

            /// The identifier of the lexicon.
            ///
            /// - Warning: The value must not change.
            public let type: String = "tools.ozone.inbox.appealActionedSubject#labelRef"

            /// The value of the label being appealed.
            ///
            /// - Note: According to the AT Protocol specifications: "Label being appealed."
            public let value: String

            public init(value: String) {
                self.value = value
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.value = try container.decode(String.self, forKey: .value)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.type, forKey: .type)
                try container.encode(self.value, forKey: .value)
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
                case value = "val"
            }
        }

        /// A reference to the takedown being appealed.
        public struct TakedownReference: Sendable, Codable {

            /// The identifier of the lexicon.
            ///
            /// - Warning: The value must not change.
            public let type: String = "tools.ozone.inbox.appealActionedSubject#takedownRef"

            public init() {}

            public init(from decoder: any Decoder) throws {}

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.type, forKey: .type)
            }

            enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }

    /// A request body model for appealing a moderation action.
    ///
    /// - Note: According to the AT Protocol specifications: "Appeal a moderation action affecting
    /// the user's account or content."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.appealActionedSubject`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/appealActionedSubject.json
    public struct AppealActionedSubjectRequestBody: Sendable, Codable {

        /// The moderation action being appealed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Moderation action being appealed."
        public let action: ActionUnion?

        /// The subject being appealed.
        ///
        /// - Note: According to the AT Protocol specifications: "Subject being appealed."
        public let subject: SubjectUnion

        /// An explanation for the appeal. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Optional explanation supplied by
        /// the user."
        public let reason: String?

        /// The moderation tool information for tracing the source of the appeal. Optional.
        public let moderationTool: ComAtprotoLexicon.Moderation.CreateReportRequestBody.ModerationTool?

        public init(action: ActionUnion? = nil, subject: SubjectUnion, reason: String? = nil,
                    moderationTool: ComAtprotoLexicon.Moderation.CreateReportRequestBody.ModerationTool? = nil) {
            self.action = action
            self.subject = subject
            self.reason = reason
            self.moderationTool = moderationTool
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.action = try container.decodeIfPresent(ActionUnion.self, forKey: .action)
            self.subject = try container.decode(SubjectUnion.self, forKey: .subject)
            self.reason = try container.decodeIfPresent(String.self, forKey: .reason)
            self.moderationTool = try container.decodeIfPresent(
                ComAtprotoLexicon.Moderation.CreateReportRequestBody.ModerationTool.self,
                forKey: .moderationTool
            )
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.action, forKey: .action)
            try container.encode(self.subject, forKey: .subject)

            try container.truncatedEncodeIfPresent(self.reason, forKey: .reason, upToCharacterLength: 2_000)

            try container.encodeIfPresent(self.moderationTool, forKey: .moderationTool)
        }

        enum CodingKeys: String, CodingKey {
            case action
            case subject
            case reason
            case moderationTool = "modTool"
        }

        // Unions
        /// A reference containing the list of moderation actions that can be appealed.
        public enum ActionUnion: ATUnionProtocol {

            /// A reference to a moderation action.
            case actionReference(AppealActionedSubject.ActionReference)

            /// A reference to a label.
            case labelReference(AppealActionedSubject.LabelReference)

            /// A reference to a takedown.
            case takedownReference(AppealActionedSubject.TakedownReference)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "tools.ozone.inbox.appealActionedSubject#actionRef":
                        self = .actionReference(try AppealActionedSubject.ActionReference(from: decoder))
                    case "tools.ozone.inbox.appealActionedSubject#labelRef":
                        self = .labelReference(try AppealActionedSubject.LabelReference(from: decoder))
                    case "tools.ozone.inbox.appealActionedSubject#takedownRef":
                        self = .takedownReference(try AppealActionedSubject.TakedownReference(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .actionReference(let value):
                        try value.encode(to: encoder)
                    case .labelReference(let value):
                        try value.encode(to: encoder)
                    case .takedownReference(let value):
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
}
