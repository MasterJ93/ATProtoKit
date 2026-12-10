//
//  ComAtprotoSpaceGetRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// An output model for getting a record from a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a single record from a space repo.
    /// Responses are authenticated with a MAC. Requires auth as the repo's account or with a space
    /// credential; implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.getRecord`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/getRecord.json
    public struct GetRecordOutput: Sendable, Codable {

        /// The URI of the record.
        public let uri: String

        /// The CID of the record.
        public let cid: String

        /// The value of the record.
        public let value: UnknownType
    }
}
