//
//  ComAtprotoSpaceConfirmRegistration.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A request body model for confirming a new notification registration.
    ///
    /// - Note: According to the AT Protocol specifications: "Confirm a new notification registration.
    /// Called by the space host on an endpoint passed to authorizeSpaceSync, before registering it.
    /// The syncing service checks that it issued the token for the space, and echoes back
    /// the challenge."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.confirmRegistration`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/confirmRegistration.json
    public struct ConfirmRegistrationRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The token the endpoint was registered with.
        ///
        /// - Important: Current maximum length is 512 characters.
        public let token: String

        /// The challenge to echo back.
        ///
        /// - Important: Current maximum length is 512 characters.
        public let challenge: String

        public init(space: String, token: String, challenge: String) {
            self.space = space
            self.token = token
            self.challenge = challenge
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.space, forKey: .space)
            try container.truncatedEncode(self.token, forKey: .token, upToCharacterLength: 512)
            try container.truncatedEncode(self.challenge, forKey: .challenge, upToCharacterLength: 512)
        }

        enum CodingKeys: String, CodingKey {
            case space
            case token
            case challenge
        }
    }

    /// An output model for confirming a new notification registration.
    ///
    /// - Note: According to the AT Protocol specifications: "Confirm a new notification registration.
    /// Called by the space host on an endpoint passed to authorizeSpaceSync, before registering it.
    /// The syncing service checks that it issued the token for the space, and echoes back
    /// the challenge."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.confirmRegistration`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/confirmRegistration.json
    public struct ConfirmRegistrationOutput: Sendable, Codable {

        /// The challenge that was echoed back.
        ///
        /// - Important: Current maximum length is 512 characters.
        public let challenge: String
    }
}
