//
//  ComAtprotoRepoApplyWrites.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-20.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Repository {

    /// The main data model definition for applying batch CRUD transactions.
    ///
    /// - Note: According to the AT Protocol specifications: "Apply a batch transaction of
    /// repository creates, updates, and deletes. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.repo.applyWrites`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/repo/applyWrites.json
    public struct ApplyWrites: Sendable, Codable {

        /// A data model definition for a "Create" write operation.
        ///
        /// - Note: According to the AT Protocol specifications: "Operation which creates a
        /// new record."
        ///
        /// - SeeAlso: This is based on the [`com.atproto.repo.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/repo/applyWrites.json
        public struct Create: Sendable, Codable {

            /// The NSID of the collection.
            public let collection: String

            /// The record key of the write operation. Optional.
            ///
            /// - Important: Current maximum length is 512 characters.
            ///
            /// - Note: According to the AT Protocol specifications: "NOTE: maxLength is redundant
            /// with record-key format. Keeping it temporarily to ensure backwards compatibility."
            public let recordKey: String?

            /// The value of the write operation.
            public let value: UnknownType

            public init(collection: String, recordKey: String? = nil, value: UnknownType) {
                self.collection = collection
                self.recordKey = recordKey
                self.value = value
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.collection, forKey: .collection)
                try container.truncatedEncodeIfPresent(self.recordKey, forKey: .recordKey, upToCharacterLength: 512)
                try container.encode(self.value, forKey: .value)
            }

            enum CodingKeys: String, CodingKey {
                case collection
                case recordKey = "rkey"
                case value
            }
        }

        /// A data model definition for an "Update" write operation.
        ///
        /// - Note: According to the AT Protocol specifications: "Operation which updates an
        /// existing record."
        ///
        /// - SeeAlso: This is based on the [`com.atproto.repo.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/repo/applyWrites.json
        public struct Update: Sendable, Codable {

            /// The NSID of the collection.
            public let collection: String

            /// The record key of the write operation.
            public let recordKey: String

            /// The value of the write operation.
            public let value: UnknownType

            public init(collection: String, recordKey: String, value: UnknownType) {
                self.collection = collection
                self.recordKey = recordKey
                self.value = value
            }

            enum CodingKeys: String, CodingKey {
                case collection
                case recordKey = "rkey"
                case value
            }
        }

        /// A data model definition for a "Delete" write operation.
        ///
        /// - Note: According to the AT Protocol specifications: "Operation which deletes an
        /// existing record."
        ///
        /// - SeeAlso: This is based on the [`com.atproto.repo.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/repo/applyWrites.json
        public struct Delete: Sendable, Codable {

            /// The NSID of the collection.
            public let collection: String

            /// The record key of the write operation.
            public let recordKey: String

            public init(collection: String, recordKey: String) {
                self.collection = collection
                self.recordKey = recordKey
            }

            enum CodingKeys: String, CodingKey {
                case collection
                case recordKey = "rkey"
            }
        }

        /// A data model definition for a "Create" write operation result.
        ///
        /// - SeeAlso: This is based on the [`com.atproto.repo.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/repo/applyWrites.json
        public struct CreateResult: Sendable, Codable {

            /// The URI of the result of the "Create" write operation.
            public let uri: String

            /// The CID of the result of the "Create" write operation.
            public let cid: String

            /// The status of the write operation's validation.
            public let validationStatus: ValidationStatus?

            /// The status of the write operation's validation.
            public enum ValidationStatus: String, Sendable, Codable {

                /// Status is valid.
                case valid

                /// Status is unknown.
                case unknown
            }
        }

        /// A data model definition for a "Update" write operation result.
        ///
        /// - SeeAlso: This is based on the [`com.atproto.repo.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/repo/applyWrites.json
        public struct UpdateResult: Sendable, Codable {

            /// The URI of the result of the "Update" write operation.
            public let uri: String

            /// The CID of the result of the "Update" write operation.
            public let cid: String

            /// The status of the write operation's validation.
            public let validationStatus: ValidationStatus?

            /// The status of the write operation's validation.
            public enum ValidationStatus: String, Sendable, Codable {

                /// Status is valid.
                case valid

                /// Status is unknown.
                case unknown
            }
        }

        /// A data model definition for a "Delete" write operation result.
        ///
        /// - SeeAlso: This is based on the [`com.atproto.repo.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/repo/applyWrites.json
        public struct DeleteResult: Sendable, Codable {}
    }

    /// A request body model for applying batch CRUD transactions.
    ///
    /// - Note: According to the AT Protocol specifications: "Apply a batch transaction of
    /// repository creates, updates, and deletes. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.repo.applyWrites`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/repo/applyWrites.json
    public struct ApplyWritesRequestBody: Sendable, Codable {

        /// The decentralized identifier (DID) or handle of the repository.
        ///
        /// - Note: According to the AT Protocol specifications: "The handle or DID of the repo
        /// (aka, current account)."
        public let repositoryDID: String

        /// Indicates whether the operation should be validated. Optional. Defaults to `true`.
        ///
        /// - Note: According to the AT Protocol specifications: "Can be set to 'false' to skip
        /// Lexicon schema validation of record data across all operations, 'true' to require it,
        /// or leave unset to validate only for known Lexicons."
        public let shouldValidate: Bool?

        /// The write operation itself.
        public let writes: [WritesUnion]?

        /// Swaps out an operation based on the CID. Optional.
        ///
        /// - Important: If a value is entered in here, the entire operation will fail if there is
        /// no matching value in the repository.
        ///
        /// - Note: According to the AT Protocol specifications: "If provided, the entire operation
        /// will fail if the current repo commit CID does not match this value. Used to prevent
        /// conflicting repo mutations."
        public let swapCommit: String?

        enum CodingKeys: String, CodingKey {
            case repositoryDID = "repo"
            case shouldValidate = "validate"
            case writes
            case swapCommit
        }

        /// The write operation itself.
        public enum WritesUnion: ATUnionProtocol {

            /// A "Create" write operation.
            case create(ComAtprotoLexicon.Repository.ApplyWrites.Create)

            /// An "Update" write operation.
            case update(ComAtprotoLexicon.Repository.ApplyWrites.Update)

            /// A "Delete" write operation.
            case delete(ComAtprotoLexicon.Repository.ApplyWrites.Delete)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "com.atproto.repo.applyWrites#create":
                        self = .create(try ComAtprotoLexicon.Repository.ApplyWrites.Create(from: decoder))
                    case "com.atproto.repo.applyWrites#update":
                        self = .update(try ComAtprotoLexicon.Repository.ApplyWrites.Update(from: decoder))
                    case "com.atproto.repo.applyWrites#delete":
                        self = .delete(try ComAtprotoLexicon.Repository.ApplyWrites.Delete(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .create(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.repo.applyWrites#create", forKey: .type)
                        try value.encode(to: encoder)
                    case .update(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.repo.applyWrites#update", forKey: .type)
                        try value.encode(to: encoder)
                    case .delete(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.repo.applyWrites#delete", forKey: .type)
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

    /// An output model for applying batch CRUD transactions.
    ///
    /// - Note: According to the AT Protocol specifications: "Apply a batch transaction of
    /// repository creates, updates, and deletes. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.repo.applyWrites`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/repo/applyWrites.json
    public struct ApplyWritesOutput: Sendable, Codable {

        /// The commit of the writes. Optional.
        public let commit: ComAtprotoLexicon.Repository.CommitMetaDefinition?

        /// An array of results. Optional.
        public let results: [ResultsUnion]?

        // Unions
        /// An array of results.
        public enum ResultsUnion: ATUnionProtocol {

            /// A "Create" write operation result.
            case createResult(ComAtprotoLexicon.Repository.ApplyWrites.CreateResult)

            /// An "Update" write operation result.
            case updateResult(ComAtprotoLexicon.Repository.ApplyWrites.UpdateResult)

            /// A "Delete" write operation result.
            case deleteResult(ComAtprotoLexicon.Repository.ApplyWrites.DeleteResult)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "com.atproto.repo.applyWrites#createResult":
                        self = .createResult(try ComAtprotoLexicon.Repository.ApplyWrites.CreateResult(from: decoder))
                    case "com.atproto.repo.applyWrites#updateResult":
                        self = .updateResult(try ComAtprotoLexicon.Repository.ApplyWrites.UpdateResult(from: decoder))
                    case "com.atproto.repo.applyWrites#deleteResult":
                        self = .deleteResult(try ComAtprotoLexicon.Repository.ApplyWrites.DeleteResult(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .createResult(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.repo.applyWrites#createResult", forKey: .type)
                        try value.encode(to: encoder)
                    case .updateResult(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.repo.applyWrites#updateResult", forKey: .type)
                        try value.encode(to: encoder)
                    case .deleteResult(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.repo.applyWrites#deleteResult", forKey: .type)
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
}
