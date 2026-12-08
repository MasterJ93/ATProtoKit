//
//  ComAtprotoSpaceListRecords.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// The main data model definition for listing records in a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "List records in a space repo, optionally
    /// filtered by collection. Requires auth as the repo's account or with a space credential;
    /// implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listRecords`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listRecords.json
    public struct ListRecords: Sendable, Codable {

        /// A data model definition for a record in a space repository.
        ///
        /// - SeeAlso: This is based on the [`com.atproto.space.listRecords`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listRecords.json
        public struct Record: Sendable, Codable {

            /// The Namespaced Identifier (NSID) of the record collection.
            public let collection: String

            /// The record key of the record.
            public let recordKey: String

            /// The CID of the record.
            public let cid: String

            /// The value of the record. Optional.
            public let value: UnknownType?

            enum CodingKeys: String, CodingKey {
                case collection
                case recordKey = "rkey"
                case cid
                case value
            }
        }
    }

    /// An output model for listing records in a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "List records in a space repo, optionally
    /// filtered by collection. Requires auth as the repo's account or with a space credential;
    /// implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listRecords`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listRecords.json
    public struct ListRecordsOutput: Sendable, Codable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of records.
        public let records: [ListRecords.Record]
    }
}
