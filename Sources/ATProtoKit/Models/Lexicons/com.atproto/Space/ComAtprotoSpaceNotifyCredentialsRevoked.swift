//
//  ComAtprotoSpaceNotifyCredentialsRevoked.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A request body model for notifying a repository host that space credentials have been revoked.
    ///
    /// - Note: According to the AT Protocol specifications: "Notify a repo host that space
    /// credentials have been revoked. Sent by the space host. Requires service auth, implemented
    /// by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.notifyCredentialsRevoked`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/notifyCredentialsRevoked.json
    public struct NotifyCredentialsRevokedRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// An array of the IDs of the revoked credentials.
        ///
        /// - Note: According to the AT Protocol specifications: "The IDs (jti) of the
        /// revoked credentials."
        ///
        /// - Important: Current maximum length is 100 items.
        public let credentials: [String]

        public init(space: String, credentials: [String]) {
            self.space = space
            self.credentials = credentials
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.space, forKey: .space)
            try container.truncatedEncode(self.credentials, forKey: .credentials, upToArrayLength: 100)
        }

        enum CodingKeys: String, CodingKey {
            case space
            case credentials
        }
    }
}
