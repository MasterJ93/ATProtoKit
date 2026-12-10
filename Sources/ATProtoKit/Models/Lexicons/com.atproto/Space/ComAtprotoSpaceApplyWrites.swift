//
//  ComAtprotoSpaceApplyWrites.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// The main data model definition for applying batch write operations to a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Apply a batch transaction of creates,
    /// updates, and deletes to a space repo. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.applyWrites`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/applyWrites.json
    public struct ApplyWrites: Sendable, Codable {

        /// A data model definition for a "Create" write operation.
        ///
        /// - Note: According to the AT Protocol specifications: "Operation which creates a
        /// new record."
        ///
        /// - SeeAlso: This is based on the [`com.atproto.space.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/applyWrites.json
        public struct Create: Sendable, Codable {

            /// The Namespaced Identifier (NSID) of the record collection.
            public let collection: String

            /// The record key of the write operation. Optional.
            public let recordKey: String?

            /// The value of the write operation.
            public let value: UnknownType

            public init(collection: String, recordKey: String? = nil, value: UnknownType) {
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

        /// A data model definition for an "Update" write operation.
        ///
        /// - Note: According to the AT Protocol specifications: "Operation which updates an
        /// existing record."
        ///
        /// - SeeAlso: This is based on the [`com.atproto.space.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/applyWrites.json
        public struct Update: Sendable, Codable {

            /// The Namespaced Identifier (NSID) of the record collection.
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
        /// - SeeAlso: This is based on the [`com.atproto.space.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/applyWrites.json
        public struct Delete: Sendable, Codable {

            /// The Namespaced Identifier (NSID) of the record collection.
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
        /// - SeeAlso: This is based on the [`com.atproto.space.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/applyWrites.json
        public struct CreateResult: Sendable, Codable {

            /// The URI of the result of the "Create" write operation.
            public let uri: String

            /// The CID of the result of the "Create" write operation.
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

        /// A data model definition for an "Update" write operation result.
        ///
        /// - SeeAlso: This is based on the [`com.atproto.space.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/applyWrites.json
        public struct UpdateResult: Sendable, Codable {

            /// The URI of the result of the "Update" write operation.
            public let uri: String

            /// The CID of the result of the "Update" write operation.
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

        /// A data model definition for a "Delete" write operation result.
        ///
        /// - SeeAlso: This is based on the [`com.atproto.space.applyWrites`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/applyWrites.json
        public struct DeleteResult: Sendable, Codable {}
    }

    /// A request body model for applying batch write operations to a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Apply a batch transaction of creates,
    /// updates, and deletes to a space repo. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.applyWrites`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/applyWrites.json
    public struct ApplyWritesRequestBody: Sendable, Codable {

        /// The reference of the space.
        public let space: String

        /// The decentralized identifier (DID) of the repository.
        public let repositoryDID: String

        /// Indicates whether the operations should be validated. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Can be set to 'false' to skip
        /// Lexicon schema validation of record data across all operations, 'true' to require it,
        /// or leave unset to validate only for known Lexicons."
        public let shouldValidate: Bool?

        /// An array of write operations.
        public let writes: [WritesUnion]

        public init(space: String, repositoryDID: String, shouldValidate: Bool? = nil, writes: [WritesUnion]) {
            self.space = space
            self.repositoryDID = repositoryDID
            self.shouldValidate = shouldValidate
            self.writes = writes
        }

        enum CodingKeys: String, CodingKey {
            case space
            case repositoryDID = "repo"
            case shouldValidate = "validate"
            case writes
        }

        // Unions
        /// A reference containing the list of write operations.
        public enum WritesUnion: ATUnionProtocol {

            /// A "Create" write operation.
            case create(ComAtprotoLexicon.Space.ApplyWrites.Create)

            /// An "Update" write operation.
            case update(ComAtprotoLexicon.Space.ApplyWrites.Update)

            /// A "Delete" write operation.
            case delete(ComAtprotoLexicon.Space.ApplyWrites.Delete)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "com.atproto.space.applyWrites#create":
                        self = .create(try ComAtprotoLexicon.Space.ApplyWrites.Create(from: decoder))
                    case "com.atproto.space.applyWrites#update":
                        self = .update(try ComAtprotoLexicon.Space.ApplyWrites.Update(from: decoder))
                    case "com.atproto.space.applyWrites#delete":
                        self = .delete(try ComAtprotoLexicon.Space.ApplyWrites.Delete(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .create(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.space.applyWrites#create", forKey: .type)
                        try value.encode(to: encoder)
                    case .update(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.space.applyWrites#update", forKey: .type)
                        try value.encode(to: encoder)
                    case .delete(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.space.applyWrites#delete", forKey: .type)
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

    /// An output model for applying batch write operations to a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Apply a batch transaction of creates,
    /// updates, and deletes to a space repo. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.applyWrites`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/applyWrites.json
    public struct ApplyWritesOutput: Sendable, Codable {

        /// An array of results. Optional.
        public let results: [ResultsUnion]?

        // Unions
        /// A reference containing the list of write operation results.
        public enum ResultsUnion: ATUnionProtocol {

            /// A "Create" write operation result.
            case createResult(ComAtprotoLexicon.Space.ApplyWrites.CreateResult)

            /// An "Update" write operation result.
            case updateResult(ComAtprotoLexicon.Space.ApplyWrites.UpdateResult)

            /// A "Delete" write operation result.
            case deleteResult(ComAtprotoLexicon.Space.ApplyWrites.DeleteResult)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "com.atproto.space.applyWrites#createResult":
                        self = .createResult(try ComAtprotoLexicon.Space.ApplyWrites.CreateResult(from: decoder))
                    case "com.atproto.space.applyWrites#updateResult":
                        self = .updateResult(try ComAtprotoLexicon.Space.ApplyWrites.UpdateResult(from: decoder))
                    case "com.atproto.space.applyWrites#deleteResult":
                        self = .deleteResult(try ComAtprotoLexicon.Space.ApplyWrites.DeleteResult(from: decoder))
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
                        try container.encode("com.atproto.space.applyWrites#createResult", forKey: .type)
                        try value.encode(to: encoder)
                    case .updateResult(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.space.applyWrites#updateResult", forKey: .type)
                        try value.encode(to: encoder)
                    case .deleteResult(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.space.applyWrites#deleteResult", forKey: .type)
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
