//
//  ToolsOzoneServerGetConfig.swift
//
//
//  Created by Christopher Jr Riley on 2024-06-05.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Server {

    /// The main data model definition for retrieving details about the Ozone
    /// server's configuration.
    ///
    /// - Note: According to the AT Protocol specifications: "Get details about ozone's
    /// server configuration."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.server.getConfig`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/server/getConfig.json
    public struct GetConfiguration: Sendable, Codable {

        /// The service configuration of the Ozone server.
        public struct ServiceConfiguration: Sendable, Codable {

            /// The URL of the service configuration. Optional.
            public let serviceURL: String?

            enum CodingKeys: String, CodingKey {
                case serviceURL = "url"
            }
        }

        /// The view configuration of the Ozone server.
        public struct ViewerConfiguration: Sendable, Codable {

            /// The role of the user viewing the Ozone server. Optional.
            public let role: Role?

            /// The role of the user viewing the Ozone server.
            public enum Role: Sendable, Codable, ATLexiconKnownValue {

                /// Indicates an adminstrator role.
                case roleAdmin

                /// Indicates an moderator role.
                case roleModerator

                /// Indicates a triage role.
                case roleTriage

                /// Indicates a role verifier.
                case roleVerifier

                /// An unknown value that the object may contain.
                case unknownValue(String)

                /// Provides the raw string value for encoding, decoding, and comparison.
                public var rawValue: String {
                    switch self {
                        case .roleAdmin:
                            return "tools.ozone.team.defs#roleAdmin"
                        case .roleModerator:
                            return "tools.ozone.team.defs#roleModerator"
                        case .roleTriage:
                            return "tools.ozone.team.defs#roleTriage"
                        case .roleVerifier:
                            return "tools.ozone.team.defs#roleVerifier"
                        case .unknownValue(let value):
                            return value
                    }
                }

                public init(rawValue: String) {
                    switch rawValue {
                        case "tools.ozone.team.defs#roleAdmin":
                            self = .roleAdmin
                        case "tools.ozone.team.defs#roleModerator":
                            self = .roleModerator
                        case "tools.ozone.team.defs#roleTriage":
                            self = .roleTriage
                        case "tools.ozone.team.defs#roleVerifier":
                            self = .roleVerifier
                        default:
                            self = .unknownValue(rawValue)
                    }
                }
            }
        }
    }

    /// An output model for retrieving details about the Ozone server's configuration.
    ///
    /// - Note: According to the AT Protocol specifications: "Get details about ozone's
    /// server configuration."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.server.getConfig`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/server/getConfig.json
    public struct GetConfigurationOutput: Sendable, Codable {

        /// The AppView configurations of the Ozone server.
        public let appview: GetConfiguration.ServiceConfiguration?

        /// The Personal Data Server (PDS) configurations of the Ozone server.
        public let pds: GetConfiguration.ServiceConfiguration?

        /// The blob divert configurations of the Ozone server.
        public let blobDivert: GetConfiguration.ServiceConfiguration?

        /// The chat service configurations of the Ozone server.
        public let chat: GetConfiguration.ServiceConfiguration?

        /// The viewer configurations of the Ozone server.
        public let viewer: GetConfiguration.ViewerConfiguration?

        /// The decentralized identifier of the configuration. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The did of the verifier used
        /// for verification."
        public let verifierDID: String?

        enum CodingKeys: String, CodingKey {
            case appview
            case pds
            case blobDivert
            case chat
            case viewer
            case verifierDID = "verifierDid"
        }
    }
}
