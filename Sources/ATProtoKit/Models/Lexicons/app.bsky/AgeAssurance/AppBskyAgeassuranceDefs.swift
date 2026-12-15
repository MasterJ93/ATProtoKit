//
//  AppBskyAgeassuranceDefs.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2025-12-02.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.AgeAssurance {

    /// A definition model for the access level granted based on processed Age Assurance data.
    ///
    /// - Note: According to the AT Protocol specifications: "The access level granted based on Age
    /// Assurance data we've processed."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public enum AccessDefinition: Sendable, Hashable, ATLexiconKnownValue {

        ///
        case unknown

        ///
        case none

        ///
        case safe

        ///
        case full

        /// An unknown value that the object may contain.
        case unknownValue(String)

        /// Provides the raw string value for encoding, decoding, and comparison.
        public var rawValue: String {
            switch self {
                case .unknown:
                    return "unknown"
                case .none:
                    return "none"
                case .safe:
                    return "safe"
                case .full:
                    return "full"
                case .unknownValue(let value):
                    return value
            }
        }

        public init(rawValue: String) {
            switch rawValue {
                case "unknown":
                    self = .unknown
                case "none":
                    self = .none
                case "safe":
                    self = .safe
                case "full":
                    self = .full
                default:
                    self = .unknownValue(rawValue)
            }
        }
    }

    /// A definition model for the status of the Age Assurance process.
    ///
    /// - Note: According to the AT Protocol specifications: "The status of the Age Assurance process."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public enum StatusDefinition: Sendable, Hashable, ATLexiconKnownValue {

        ///
        case unknown

        ///
        case pending

        ///
        case assured

        ///
        case blocked

        /// An unknown value that the object may contain.
        case unknownValue(String)

        /// Provides the raw string value for encoding, decoding, and comparison.
        public var rawValue: String {
            switch self {
                case .unknown:
                    return "unknown"
                case .pending:
                    return "pending"
                case .assured:
                    return "assured"
                case .blocked:
                    return "blocked"
                case .unknownValue(let value):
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
                case "blocked":
                    self = .blocked
                default:
                    self = .unknownValue(rawValue)
            }
        }
    }

    /// A definition model for the user's computed Age Assurance state.
    ///
    /// - Note: According to the AT Protocol specifications: "The user's computed Age Assurance state."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct StateDefinition: Sendable, Codable {

        /// Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The timestamp when this state was
        /// last updated."
        public let lastInitiatedAt: Date?

        /// The status of the Age Assurance process.
        public let status: StatusDefinition

        /// The access level granted based on processed Age Assurance data.
        public let access: AccessDefinition
        
        public init(lastInitiatedAt: Date?, status: StatusDefinition, access: AccessDefinition) {
            self.lastInitiatedAt = lastInitiatedAt
            self.status = status
            self.access = access
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.lastInitiatedAt = try container.decodeDateIfPresent(forKey: .lastInitiatedAt)
            self.status = try container.decode(AppBskyLexicon.AgeAssurance.StatusDefinition.self, forKey: .status)
            self.access = try container.decode(AppBskyLexicon.AgeAssurance.AccessDefinition.self, forKey: .access)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: AppBskyLexicon.AgeAssurance.StateDefinition.CodingKeys.self)

            try container.encodeDateIfPresent(self.lastInitiatedAt, forKey: .lastInitiatedAt)
            try container.encode(self.status, forKey: .status)
            try container.encode(self.access, forKey: .access)
        }

        enum CodingKeys: CodingKey {
            case lastInitiatedAt
            case status
            case access
        }
    }

    /// A definition model for additional metadata required to compute Age Assurance state on the client.
    ///
    /// - Note: According to the AT Protocol specifications: "Additional metadata needed to compute Age
    /// Assurance state client-side."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct StateMetadataDefinition: Sendable, Codable {

        ///  Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The account creation timestamp."
        public let accountCreatedAt: Date?

        public init(accountCreatedAt: Date?) {
            self.accountCreatedAt = accountCreatedAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.accountCreatedAt = try container.decodeDateIfPresent(forKey: .accountCreatedAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeDateIfPresent(self.accountCreatedAt, forKey: .accountCreatedAt)
        }

        enum CodingKeys: CodingKey {
            case accountCreatedAt
        }
    }

    /// A definition model for the Age Assurance configuration.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct ConfigDefinition: Sendable, Codable {

        /// An array of the Age Assurance configurations for each region.
        ///
        /// - Note: According to the AT Protocol specifications: "The per-region Age
        /// Assurance configuration."
        public let regions: [AppBskyLexicon.AgeAssurance.ConfigRegionDefinition]
    }

    /// A definition model for the Age Assurance configuration of a specific region.
    ///
    /// - Note: According to the AT Protocol specifications: "The Age Assurance configuration for a specific region."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct ConfigRegionDefinition: Sendable, Codable {

        /// An array of platforms the configuration applies to. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The platforms this configuration
        /// applies to. If omitted, the configuration applies to all platforms."
        public let platforms: [Platform]?

        /// The country code the configuration applies to.
        ///
        /// - Note: According to the AT Protocol specifications: "The ISO 3166-1 alpha-2 country code
        /// this configuration applies to."
        public let countryCode: String

        /// The region code the configuration applies to. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The ISO 3166-2 region code this
        /// configuration applies to. If omitted, the configuration applies to the entire country."
        public let regionCode: String?

        /// The minimum age required to use Bluesky in the region.
        ///
        /// - Note: According to the AT Protocol specifications: "The minimum age (as a whole integer)
        /// required to use Bluesky in this region."
        public let minAccessAge: Int

        /// An array of additional verification methods permitted in the region. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Verification methods permitted in
        /// this region in addition to the third-party (KWS) flow, which is always supported. `device`
        /// permits using the native on-device age APIs (e.g. Apple Declared Age Range, Google Play
        /// Age Signals)."
        public let additionalVerificationMethods: [VerificationMethod]?

        /// An array of Age Assurance rules that apply to the region.
        ///
        /// - Note: According to the AT Protocol specifications: "The ordered list of Age Assurance
        /// rules that apply to this region. Rules should be applied in order, and the first matching
        /// rule determines the access level granted. The rules array should always include a default
        /// rule as the last item."
        public let rules: [RulesUnion]

        // Enums
        /// A platform the Age Assurance configuration applies to.
        public enum Platform: Sendable, Codable, Hashable, ATLexiconKnownValue {

            /// The web platform.
            case web

            /// The iOS platform.
            case ios

            /// The Android platform.
            case android

            /// An unknown value that the object may contain.
            case unknown(String)

            public var rawValue: String {
                switch self {
                    case .web:
                        return "web"
                    case .ios:
                        return "ios"
                    case .android:
                        return "android"
                    case .unknown(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "web":
                        self = .web
                    case "ios":
                        self = .ios
                    case "android":
                        self = .android
                    default:
                        self = .unknown(rawValue)
                }
            }
        }

        /// A verification method permitted in addition to the third-party (KWS) flow.
        public enum VerificationMethod: Sendable, Codable, Hashable, ATLexiconKnownValue {

            /// The native on-device age APIs.
            case device

            /// An unknown value that the object may contain.
            case unknown(String)

            public var rawValue: String {
                switch self {
                    case .device:
                        return "device"
                    case .unknown(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "device":
                        self = .device
                    default:
                        self = .unknown(rawValue)
                }
            }
        }

        // Unions
        /// A reference containing the list of Age Assurance rules.
        public enum RulesUnion: ATUnionProtocol, Equatable, Hashable {

            /// An Age Assurance rule that applies by default.
            case configRegionRuleDefault(AppBskyLexicon.AgeAssurance.ConfigRegionRuleDefaultDefinition)

            /// An Age Assurance rule that applies if the user has declared to be equal to or over a certain age.
            case configRegionRuleIfDeclaredOverAge(AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfDeclaredOverAgeDefinition)

            /// An Age Assurance rule that applies if the user has declared to be under a certain age.
            case configRegionRuleIfDeclaredUnderAge(AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfDeclaredUnderAgeDefinition)

            /// An Age Assurance rule that applies if the user has been assured to be equal to or over a certain age.
            case configRegionRuleIfAssuredOverAge(AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfAssuredOverAgeDefinition)

            /// An Age Assurance rule that applies if the user has been assured to be under a certain age.
            case configRegionRuleIfAssuredUnderAge(AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfAssuredUnderAgeDefinition)

            /// An Age Assurance rule that applies if the user account is equal to or newer than a certain date.
            case configRegionRuleIfAccountNewerThan(AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfAccountNewerThanDefinition)

            /// An Age Assurance rule that applies if the user account is older than a certain date.
            case configRegionRuleIfAccountOlderThan(AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfAccountOlderThanDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.ageassurance.defs#configRegionRuleDefault":
                        self = .configRegionRuleDefault(try AppBskyLexicon.AgeAssurance.ConfigRegionRuleDefaultDefinition(from: decoder))
                    case "app.bsky.ageassurance.defs#configRegionRuleIfDeclaredOverAge":
                        self = .configRegionRuleIfDeclaredOverAge(try AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfDeclaredOverAgeDefinition(from: decoder))
                    case "app.bsky.ageassurance.defs#configRegionRuleIfDeclaredUnderAge":
                        self = .configRegionRuleIfDeclaredUnderAge(try AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfDeclaredUnderAgeDefinition(from: decoder))
                    case "app.bsky.ageassurance.defs#configRegionRuleIfAssuredOverAge":
                        self = .configRegionRuleIfAssuredOverAge(try AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfAssuredOverAgeDefinition(from: decoder))
                    case "app.bsky.ageassurance.defs#configRegionRuleIfAssuredUnderAge":
                        self = .configRegionRuleIfAssuredUnderAge(try AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfAssuredUnderAgeDefinition(from: decoder))
                    case "app.bsky.ageassurance.defs#configRegionRuleIfAccountNewerThan":
                        self = .configRegionRuleIfAccountNewerThan(try AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfAccountNewerThanDefinition(from: decoder))
                    case "app.bsky.ageassurance.defs#configRegionRuleIfAccountOlderThan":
                        self = .configRegionRuleIfAccountOlderThan(try AppBskyLexicon.AgeAssurance.ConfigRegionRuleIfAccountOlderThanDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .configRegionRuleDefault(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.ageassurance.defs#configRegionRuleDefault", forKey: .type)
                        try value.encode(to: encoder)
                    case .configRegionRuleIfDeclaredOverAge(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.ageassurance.defs#configRegionRuleIfDeclaredOverAge", forKey: .type)
                        try value.encode(to: encoder)
                    case .configRegionRuleIfDeclaredUnderAge(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.ageassurance.defs#configRegionRuleIfDeclaredUnderAge", forKey: .type)
                        try value.encode(to: encoder)
                    case .configRegionRuleIfAssuredOverAge(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.ageassurance.defs#configRegionRuleIfAssuredOverAge", forKey: .type)
                        try value.encode(to: encoder)
                    case .configRegionRuleIfAssuredUnderAge(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.ageassurance.defs#configRegionRuleIfAssuredUnderAge", forKey: .type)
                        try value.encode(to: encoder)
                    case .configRegionRuleIfAccountNewerThan(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.ageassurance.defs#configRegionRuleIfAccountNewerThan", forKey: .type)
                        try value.encode(to: encoder)
                    case .configRegionRuleIfAccountOlderThan(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.ageassurance.defs#configRegionRuleIfAccountOlderThan", forKey: .type)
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

    /// A definition model for the default Age Assurance rule.
    ///
    /// - Note: According to the AT Protocol specifications: "Age Assurance rule that applies by default."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct ConfigRegionRuleDefaultDefinition: Sendable, Codable, Equatable, Hashable {

        /// The access level granted by the rule.
        public let access: AccessDefinition
    }

    /// A definition model for an Age Assurance rule that applies if the user has declared to be equal to or over a certain age.
    ///
    /// - Note: According to the AT Protocol specifications: "Age Assurance rule that applies if the user has declared themselves equal-to or over a certain age."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct ConfigRegionRuleIfDeclaredOverAgeDefinition: Sendable, Codable, Equatable, Hashable {

        /// The age threshold of the rule.
        ///
        /// - Note: According to the AT Protocol specifications: "The age threshold as a whole integer."
        public let age: Int

        /// The access level granted by the rule.
        public let access: AccessDefinition
    }

    /// A definition model for an Age Assurance rule that applies if the user has declared to be under a certain age.
    ///
    /// - Note: According to the AT Protocol specifications: "Age Assurance rule that applies if the user has declared themselves under a certain age."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct ConfigRegionRuleIfDeclaredUnderAgeDefinition: Sendable, Codable, Equatable, Hashable {

        /// The age threshold of the rule.
        ///
        /// - Note: According to the AT Protocol specifications: "The age threshold as a whole integer."
        public let age: Int

        /// The access level granted by the rule.
        public let access: AccessDefinition
    }

    /// A definition model for an Age Assurance rule that applies if the user has been assured to be equal to or over a certain age.
    ///
    /// - Note: According to the AT Protocol specifications: "Age Assurance rule that applies if the user has been assured to be equal-to or over a certain age."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct ConfigRegionRuleIfAssuredOverAgeDefinition: Sendable, Codable, Equatable, Hashable {

        /// The age threshold of the rule.
        ///
        /// - Note: According to the AT Protocol specifications: "The age threshold as a whole integer."
        public let age: Int

        /// The access level granted by the rule.
        public let access: AccessDefinition
    }

    /// A definition model for an Age Assurance rule that applies if the user has been assured to be under a certain age.
    ///
    /// - Note: According to the AT Protocol specifications: "Age Assurance rule that applies if the user has been assured to be under a certain age."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct ConfigRegionRuleIfAssuredUnderAgeDefinition: Sendable, Codable, Equatable, Hashable {

        /// The age threshold of the rule.
        ///
        /// - Note: According to the AT Protocol specifications: "The age threshold as a whole integer."
        public let age: Int

        /// The access level granted by the rule.
        public let access: AccessDefinition
    }

    /// A definition model for an Age Assurance rule that applies if the user account is equal to or newer than a certain date.
    ///
    /// - Note: According to the AT Protocol specifications: "Age Assurance rule that applies if the account is equal-to or newer than a certain date."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct ConfigRegionRuleIfAccountNewerThanDefinition: Sendable, Codable, Equatable, Hashable {

        /// The date threshold of the rule.
        ///
        /// - Note: According to the AT Protocol specifications: "The date threshold as a datetime string."
        public let date: Date

        /// The access level granted by the rule.
        public let access: AccessDefinition

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.date = try container.decodeDate(forKey: .date)
            self.access = try container.decode(AppBskyLexicon.AgeAssurance.AccessDefinition.self, forKey: .access)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeDate(self.date, forKey: .date)
            try container.encode(self.access, forKey: .access)
        }

        enum CodingKeys: CodingKey {
            case date
            case access
        }
    }

    /// A definition model for an Age Assurance rule that applies if the user account is older than a certain date.
    ///
    /// - Note: According to the AT Protocol specifications: "Age Assurance rule that applies if the account is older than a certain date."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct ConfigRegionRuleIfAccountOlderThanDefinition: Sendable, Codable, Equatable, Hashable {

        /// The date threshold of the rule.
        ///
        /// - Note: According to the AT Protocol specifications: "The date threshold as a datetime string."
        public let date: Date

        /// The access level granted by the rule.
        public let access: AccessDefinition

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.date = try container.decodeDate(forKey: .date)
            self.access = try container.decode(AppBskyLexicon.AgeAssurance.AccessDefinition.self, forKey: .access)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeDate(self.date, forKey: .date)
            try container.encode(self.access, forKey: .access)
        }

        enum CodingKeys: CodingKey {
            case date
            case access
        }
    }

    /// A definition model for the stored Age Assurance data.
    ///
    /// - Note: According to the AT Protocol specifications: "Object used to store Age Assurance data in stash."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/defs.json
    public struct EventDefinition: Sendable, Codable {

        /// The date and time the event was written.
        ///
        /// - Note: According to the AT Protocol specifications: "The date and time of this write operation."
        public let createdAt: Date

        /// The unique identifier of the Age Assurance flow.
        ///
        /// - Note: According to the AT Protocol specifications: "The unique identifier for this instance
        /// of the Age Assurance flow, in UUID format."
        public let attemptID: String

        /// The status of the Age Assurance process.
        ///
        /// - Note: According to the AT Protocol specifications: "The status of the Age Assurance process."
        public let status: StatusDefinition

        /// The access level granted based on processed Age Assurance data.
        ///
        /// - Note: According to the AT Protocol specifications: "The access level granted based on Age
        /// Assurance data we've processed."
        public let access: AccessDefinition

        /// The country code provided when beginning the Age Assurance flow.
        ///
        /// - Note: According to the AT Protocol specifications: "The ISO 3166-1 alpha-2 country code
        /// provided when beginning the Age Assurance flow."
        public let countryCode: String

        /// The region code provided when beginning the Age Assurance flow. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The ISO 3166-2 region code provided
        /// when beginning the Age Assurance flow."
        public let regionCode: String?

        /// The email address used for Age Assurance. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The email used for Age Assurance."
        public let email: String?

        /// The IP address used when initiating the Age Assurance flow. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The IP address used when initiating
        /// the Age Assurance flow."
        public let initIP: String?

        /// The user agent used when initiating the Age Assurance flow. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The user agent used when initiating
        /// the Age Assurance flow."
        public let initUserAgent: String?

        /// The IP address used when completing the Age Assurance flow. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The IP address used when completing
        /// the Age Assurance flow."
        public let completeIP: String?

        /// The user agent used when completing the Age Assurance flow. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The user agent used when completing
        /// the Age Assurance flow."
        public let completeUserAgent: String?

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.createdAt = try container.decodeDate(forKey: .createdAt)
            self.attemptID = try container.decode(String.self, forKey: .attemptID)
            self.status = try container.decode(AppBskyLexicon.AgeAssurance.StatusDefinition.self, forKey: .status)
            self.access = try container.decode(AppBskyLexicon.AgeAssurance.AccessDefinition.self, forKey: .access)
            self.countryCode = try container.decode(String.self, forKey: .countryCode)
            self.regionCode = try container.decodeIfPresent(String.self, forKey: .regionCode)
            self.email = try container.decodeIfPresent(String.self, forKey: .email)
            self.initIP = try container.decodeIfPresent(String.self, forKey: .initIP)
            self.initUserAgent = try container.decodeIfPresent(String.self, forKey: .initUserAgent)
            self.completeIP = try container.decodeIfPresent(String.self, forKey: .completeIP)
            self.completeUserAgent = try container.decodeIfPresent(String.self, forKey: .completeUserAgent)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeDate(self.createdAt, forKey: .createdAt)
            try container.encode(self.attemptID, forKey: .attemptID)
            try container.encode(self.status, forKey: .status)
            try container.encode(self.access, forKey: .access)
            try container.encode(self.countryCode, forKey: .countryCode)
            try container.encodeIfPresent(self.regionCode, forKey: .regionCode)
            try container.encodeIfPresent(self.email, forKey: .email)
            try container.encodeIfPresent(self.initIP, forKey: .initIP)
            try container.encodeIfPresent(self.initUserAgent, forKey: .initUserAgent)
            try container.encodeIfPresent(self.completeIP, forKey: .completeIP)
            try container.encodeIfPresent(self.completeUserAgent, forKey: .completeUserAgent)
        }

        enum CodingKeys: String, CodingKey {
            case createdAt
            case attemptID = "attemptId"
            case status
            case access
            case countryCode
            case regionCode
            case email
            case initIP = "initIp"
            case initUserAgent = "initUa"
            case completeIP = "completeIp"
            case completeUserAgent = "completeUa"
        }
    }
}
