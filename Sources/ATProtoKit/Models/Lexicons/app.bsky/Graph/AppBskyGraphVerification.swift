//
//  AppBskyGraphVerification.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2025-05-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.Graph {

    /// A record model for a verification record.
    ///
    /// - Note: According to the AT Protocol specifications: "Record declaring a verification relationship
    /// between two accounts. Verifications are only considered valid by an app if issued by an account the
    /// app considers trusted."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.verification`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/verification.json
    public struct VerificationRecord: ATRecordProtocol, Sendable {

        /// The identifier of the lexicon.
        ///
        /// - Warning: The value must not change.
        public static let type: String = "app.bsky.graph.verification"

        /// The decentralized identifier (DID) of the user account being verified.
        ///
        /// - Note: According to the AT Protocol specifications: "DID of the subject the verification
        /// applies to."
        public let subject: String

        /// The handle of the user account being verified.
        ///
        /// - Note: According to the AT Protocol specifications: "Handle of the subject the verification
        /// applies to at the moment of verifying, which might not be the same at the time of viewing.
        /// The verification is only valid if the current handle matches the one at the time of verifying."
        public let handle: String

        /// The display name of the user account being verified.
        ///
        /// - Note: According to the AT Protocol specifications: "Display name of the subject the
        /// verification applies to at the moment of verifying, which might not be the same at the time
        /// of viewing. The verification is only valid if the current displayName matches the one at the
        /// time of verifying."
        public let displayName: String

        /// The date and time of when the user account was verified.
        ///
        /// - Note: According to the AT Protocol specifications: "Date of when the verification
        /// was created."
        public let createdAt: Date

        public init(subject: String, handle: String, displayName: String, createdAt: Date) {
            self.subject = subject
            self.handle = handle
            self.displayName = displayName
            self.createdAt = createdAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.subject = try container.decode(String.self, forKey: .subject)
            self.handle = try container.decode(String.self, forKey: .handle)
            self.displayName = try container.decode(String.self, forKey: .displayName)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(Self.type, forKey: .type)
            try container.encode(self.subject, forKey: .subject)
            try container.encode(self.handle, forKey: .handle)
            try container.encode(self.displayName, forKey: .displayName)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
            case subject
            case handle
            case displayName
            case createdAt
        }
    }
}
