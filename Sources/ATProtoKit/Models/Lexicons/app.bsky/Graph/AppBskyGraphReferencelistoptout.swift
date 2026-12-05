//
//  AppBskyGraphReferencelistoptout.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.Graph {

    /// A record model for opting out of a reference list.
    ///
    /// - Note: According to the AT Protocol specifications: "Record requesting that its author be
    /// omitted from the public presentation of a reference list. This record is only enforced when
    /// the subject list's current purpose is app.bsky.graph.defs#referencelist. AppView indexes at
    /// most one record per actor and list pair, and ignores duplicate records."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.referencelistoptout`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/graph/referencelistoptout.json
    public struct ReferenceListOptOutRecord: ATRecordProtocol, Sendable {

        /// The identifier of the lexicon.
        ///
        /// - Warning: The value must not change.
        public static let type: String = "app.bsky.graph.referencelistoptout"

        /// The URI of the list record the user account requests to be omitted from.
        ///
        /// - Note: According to the AT Protocol specifications: "Canonical, DID-based AT URI of the
        /// app.bsky.graph.list record from which the author requests omission."
        public let listURI: String

        /// The date and time the record was created.
        public let createdAt: Date

        public init(listURI: String, createdAt: Date) {
            self.listURI = listURI
            self.createdAt = createdAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.listURI = try container.decode(String.self, forKey: .listURI)
            self.createdAt = try container.decodeDate(forKey: .createdAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(Self.type, forKey: .type)
            try container.encode(self.listURI, forKey: .listURI)
            try container.encodeDate(self.createdAt, forKey: .createdAt)
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
            case listURI = "subject"
            case createdAt
        }
    }
}
