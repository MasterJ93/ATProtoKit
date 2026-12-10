//
//  ComAtprotoSpaceCreateRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// A request body model for creating a record in a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Create a single new record in a space
    /// repo. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.createRecord`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/createRecord.json
    public struct CreateRecordRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The decentralized identifier (DID) of the repository.
        public let repositoryDID: String

        /// The Namespaced Identifier (NSID) of the record collection.
        public let collection: String        /// The record key of the record. Optional.
        public let recordKey: String?

        /// Indicates whether the record should be validated. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Can be set to 'false' to skip
        /// Lexicon schema validation of record data, 'true' to require it, or leave unset to
        /// validate only for known Lexicons."
        public let shouldValidate: Bool?

        /// The record itself.
        ///
        /// - Note: According to the AT Protocol specifications: "The record itself. Must contain a
        /// $type field."
        public let record: UnknownType

        public init(space: String, repositoryDID: String, collection: String, recordKey: String? = nil, shouldValidate: Bool? = nil, record: UnknownType) {
            self.space = space
            self.repositoryDID = repositoryDID
            self.collection = collection
            self.recordKey = recordKey
            self.shouldValidate = shouldValidate
            self.record = record
        }

        enum CodingKeys: String, CodingKey {
            case space
            case repositoryDID = "repo"
            case collection
            case recordKey = "rkey"
            case shouldValidate = "validate"
            case record
        }
    }

    /// An output model for creating a record in a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Create a single new record in a space
    /// repo. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.createRecord`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/createRecord.json
    public struct CreateRecordOutput: Sendable, Codable {

        /// The URI of the record.
        public let uri: String

        /// The CID of the record.
        public let cid: String

        /// The status of the write operation's validation. Optional.
        public let validationStatus: ValidationStatus?

        /// The status of the write operation's validation.
        public enum ValidationStatus: String, Sendable, Codable {

            /// Status is valid.
            case valid

            /// Status is unknown.
            case unknown
        }
    }
}
