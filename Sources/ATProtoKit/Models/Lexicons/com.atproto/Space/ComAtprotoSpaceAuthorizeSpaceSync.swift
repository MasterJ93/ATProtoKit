//
//  ComAtprotoSpaceAuthorizeSpaceSync.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// The main data model definition for authorizing the syncing of a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Authorize syncing a space, returning a
    /// new credential for reading data across it and the space's current revision, and optionally
    /// registering for notifications of updates to it. Depending on the space's policy, a
    /// delegation token and/or client attestation may be required. Implemented by the space host."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.authorizeSpaceSync`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/authorizeSpaceSync.json
    public struct AuthorizeSpaceSync: Sendable, Codable {

        /// A data model definition for registering an endpoint to be notified of updates.
        ///
        /// - SeeAlso: This is based on the [`com.atproto.space.authorizeSpaceSync`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/authorizeSpaceSync.json
        public struct Notify: Sendable, Codable {

            /// The base URL of the endpoint.
            ///
            /// - Note: According to the AT Protocol specifications: "Base HTTPS URL that
            /// notification methods are called against."
            public let endpoint: String

            /// The secret token of the registration.
            ///
            /// - Note: According to the AT Protocol specifications: "Opaque secret, included in the
            /// body of each request to the endpoint. The endpoint and token together identify the
            /// registration, so the token should stay the same across authorizations."
            ///
            /// - Important: Current maximum length is 512 characters.
            public let token: String

            public init(endpoint: String, token: String) {
                self.endpoint = endpoint
                self.token = token
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.endpoint, forKey: .endpoint)
                try container.truncatedEncode(self.token, forKey: .token, upToCharacterLength: 512)
            }

            enum CodingKeys: String, CodingKey {
                case endpoint
                case token
            }
        }
    }

    /// A request body model for authorizing the syncing of a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Authorize syncing a space, returning a
    /// new credential for reading data across it and the space's current revision, and optionally
    /// registering for notifications of updates to it. Depending on the space's policy, a
    /// delegation token and/or client attestation may be required. Implemented by the space host."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.authorizeSpaceSync`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/authorizeSpaceSync.json
    public struct AuthorizeSpaceSyncRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The key that the credential is bound to.
        ///
        /// - Note: According to the AT Protocol specifications: "P-256 did:key that the credential is
        /// bound to."
        public let credentialKey: String

        /// The delegation token. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Obtained from getDelegationToken."
        public let delegationToken: String?

        /// The client attestation. Optional.
        public let clientAttestation: String?

        /// The endpoint to be notified of updates to the space. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Register an endpoint to be notified
        /// of updates to the space via notifySpaceUpdate. The registration stays active while this
        /// credential is valid. After it expires, the endpoint receives only a prompt to
        /// reauthorize, or notice of the space's deletion."
        public let notify: AuthorizeSpaceSync.Notify?

        public init(space: String, credentialKey: String, delegationToken: String? = nil, clientAttestation: String? = nil, notify: AuthorizeSpaceSync.Notify? = nil) {
            self.space = space
            self.credentialKey = credentialKey
            self.delegationToken = delegationToken
            self.clientAttestation = clientAttestation
            self.notify = notify
        }
    }

    /// An output model for authorizing the syncing of a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Authorize syncing a space, returning a
    /// new credential for reading data across it and the space's current revision, and optionally
    /// registering for notifications of updates to it. Depending on the space's policy, a
    /// delegation token and/or client attestation may be required. Implemented by the space host."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.authorizeSpaceSync`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/authorizeSpaceSync.json
    public struct AuthorizeSpaceSyncOutput: Sendable, Codable {

        /// The credential for reading data across the space.
        public let credential: String

        /// The current revision of the space. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The space's current revision.
        /// Omitted before the space's first update."
        public let spaceRevision: String?

        enum CodingKeys: String, CodingKey {
            case credential
            case spaceRevision = "spaceRev"
        }
    }
}
