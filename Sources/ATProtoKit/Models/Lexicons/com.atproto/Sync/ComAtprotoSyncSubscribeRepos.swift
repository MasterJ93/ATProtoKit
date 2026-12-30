//
//  ComAtprotoSyncSubscribeRepos.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-20.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Sync {

    /// A request body model for subscribing to a Firehose event.
    public struct SubscribeRepositoriesRequestBody: Sendable, Codable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The last known event seq number to
        /// backfill from."
        public let cursor: Int?
    }

    /// A subscription container model for subscribing to a Firehose event.
    ///
    /// - Note: According to the AT Protocol specifications: "Repository event stream, aka
    /// Firehose endpoint. Outputs repo commits with diff data, and identity update events, for all
    /// repositories on the current server. See the atproto specifications for details around stream
    /// sequencing, repo versioning, CAR diff format, and more. Public and does not require auth;
    /// implemented by PDS and Relay."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.sync.subscribeRepos`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/sync/subscribeRepos.json
    public enum SubscribeRepositoriesSubscription {

        /// A message union containing the list of Firehost events.
        ///
        /// - Note: According to the AT Protocol specifications: "Repository event stream, aka
        /// Firehose endpoint. Outputs repo commits with diff data, and identity update events, for all
        /// repositories on the current server. See the atproto specifications for details around stream
        /// sequencing, repo versioning, CAR diff format, and more. Public and does not require auth;
        /// implemented by PDS and Relay."
        ///
        /// - SeeAlso: This is based on the [`com.atproto.sync.subscribeRepos`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/sync/subscribeRepos.json
        public enum MessageUnion: ATUnionProtocol, Equatable, Hashable {

            /// An update repository state.
            case commit(Commit)


            /// A repository update.
            case sync(Sync)


            /// A change to an account's identity.
            case identity(Identity)


            /// An account's status on a host (e.g.: a Personal Data Server (PDS) or a Relay).
            case account(Account)


            /// Miscellaneous information.
            case info(Info)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decode(String.self, forKey: .type)

                switch type {
                    case "com.atproto.sync.subscribeRepos#commit":
                        self = .commit(try ComAtprotoLexicon.Sync.SubscribeRepositoriesSubscription.Commit(from: decoder))
                    case "com.atproto.sync.subscribeRepos#sync":
                        self = .sync(try ComAtprotoLexicon.Sync.SubscribeRepositoriesSubscription.Sync(from: decoder))
                    case "com.atproto.sync.subscribeRepos#identity":
                        self = .identity(try ComAtprotoLexicon.Sync.SubscribeRepositoriesSubscription.Identity(from: decoder))
                    case "com.atproto.sync.subscribeRepos#account":
                        self = .account(try ComAtprotoLexicon.Sync.SubscribeRepositoriesSubscription.Account(from: decoder))
                    case "com.atproto.sync.subscribeRepos#info":
                        self = .info(try ComAtprotoLexicon.Sync.SubscribeRepositoriesSubscription.Info(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type, dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .commit(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.sync.subscribeRepos#commit", forKey: .type)
                        try value.encode(to: encoder)
                    case .sync(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.sync.subscribeRepos#sync", forKey: .type)
                        try value.encode(to: encoder)
                    case .identity(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.sync.subscribeRepos#identity", forKey: .type)
                        try value.encode(to: encoder)
                    case .account(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.sync.subscribeRepos#account", forKey: .type)
                        try value.encode(to: encoder)
                    case .info(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("com.atproto.sync.subscribeRepos#info", forKey: .type)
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

        /// A subscription event model representing an update repository state.
        ///
        /// - Note: According to the AT Protocol specifications: "Represents an update of repository state.
        /// Note that empty commits are allowed, which include no repo data changes, but an update to rev
        /// and signature."
        public struct Commit: Sendable, Codable, Equatable, Hashable {

            /// The sequence number of the message within the stream.
            ///
            /// - Note: According to the AT Protocol specifications: "The stream sequence number of
            /// this message."
            public let sequence: Int

            /// Determines whether the state was rebased.
            ///
            /// - Note: According to the AT Protocol specifications: "DEPRECATED -- unused"
            public let isRebased: Bool

            /// Determines whether the event is too big.
            ///
            /// - Note: According to the AT Protocol specifications: "DEPRECATED -- replaced by #sync event and
            /// data limits. Indicates that this commit contained too many ops, or data size was too large.
            /// Consumers will need to make a separate request to get missing data."
            public let isTooBig: Bool

            /// The decentralized identifier (DID) of the repository.
            ///
            /// - Note: According to the AT Protocol specifications: "The repo this event comes from. Note that
            /// all other message types name this field 'did'."
            public let repositoryDID: String

            /// The Content Identifier (CID) of the repository commit.
            ///
            /// - Note: According to the AT Protocol specifications: "Repo commit object CID."
            public let commit: String

            /// The revision of the emitted commit that also appears in the commit object within `blocks` unless
            /// the event is `tooBig`.
            ///
            /// - Note: According to the AT Protocol specifications: "The rev of the emitted commit. Note that
            /// this information is also in the commit object included in blocks, unless this is a
            /// tooBig event."
            public let revision: String

            /// The revision of the repository's previously emitted commit. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "The rev of the last emitted commit from
            /// this repo (if any)."
            public let since: String?

            /// A Content Addressable aRchive (CAR) file of diff blocks since the prior state, rooted at the
            /// commit block.
            ///
            /// There is a maximum limit of 2,000,000 bytes.
            ///
            /// - Note: According to the AT Protocol specifications: "CAR file containing relevant blocks, as a
            /// diff since the previous repo state. The commit must be included as a block, and the commit block
            /// CID must be the first entry in the CAR header 'roots' list."
            public let blocks: Data

            /// An array of repository mutation operations in the commit.
            ///
            /// - Note: According to the AT Protocol specifications: "List of repo mutation operations in this
            /// commit (eg, records created, updated, or deleted)."
            public let operations: [RepositoryOperation]

            /// An array of blobs by their Content Identifier (CID).
            ///
            /// - Note: According to the AT Protocol specifications: "DEPRECATED -- will soon always be empty.
            /// List of new blobs (by CID) referenced by records in this commit."
            public let blobs: [String]

            /// The root Content Identifier (CID) of the repository's previous commit's
            /// Merkle Search Tree (MST) object.
            ///
            /// - Note: According to the AT Protocol specifications: "The root CID of the MST tree for the
            /// previous commit from this repo (indicated by the 'since' revision field in this message).
            /// Corresponds to the 'data' field in the repo commit object. NOTE: this field is effectively
            /// required for the 'inductive' version of firehose."
            public let previousData: String

            /// The date and time of the event's broadcast.
            ///
            /// - Note: According to the AT Protocol specifications: "Timestamp of when this message was
            /// originally broadcast."
            public let time: Date

            public init(sequence: Int, isRebased: Bool, isTooBig: Bool, repositoryDID: String, commit: String, revision: String, since: String?, blocks: Data,
                        operations: [RepositoryOperation], blobs: [String], previousData: String, time: Date) {
                self.sequence = sequence
                self.isRebased = isRebased
                self.isTooBig = isTooBig
                self.repositoryDID = repositoryDID
                self.commit = commit
                self.revision = revision
                self.since = since
                self.blocks = blocks
                self.operations = operations
                self.blobs = blobs
                self.previousData = previousData
                self.time = time
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.sequence = try container.decode(Int.self, forKey: .sequence)
                self.isRebased = try container.decode(Bool.self, forKey: .isRebased)
                self.isTooBig = try container.decode(Bool.self, forKey: .isTooBig)
                self.repositoryDID = try container.decode(String.self, forKey: .repositoryDID)
                self.commit = try container.decode(String.self, forKey: .commit)
                self.revision = try container.decode(String.self, forKey: .revision)
                self.since = try container.decodeIfPresent(String.self, forKey: .since)
                self.blocks = try container.decode(Data.self, forKey: .blocks)
                self.operations = try container.decode([RepositoryOperation].self, forKey: .operations)
                self.blobs = try container.decode([String].self, forKey: .blobs)
                self.previousData = try container.decode(String.self, forKey: .previousData)
                self.time = try container.decodeDate(forKey: .time)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.sequence, forKey: .sequence)
                try container.encode(self.isRebased, forKey: .isRebased)
                try container.encode(self.isTooBig, forKey: .isTooBig)
                try container.encode(self.repositoryDID, forKey: .repositoryDID)
                try container.encode(self.commit, forKey: .commit)
                try container.encode(self.revision, forKey: .revision)
                try container.encodeIfPresent(self.since, forKey: .since)
                try container.encode(self.blocks, forKey: .blocks)
                try container.encode(self.operations, forKey: .operations)
                try container.encode(self.blobs, forKey: .blobs)
                try container.encode(self.previousData, forKey: .previousData)
                try container.encodeDate(self.time, forKey: .time)
            }

            enum CodingKeys: String, CodingKey {
                case sequence = "seq"
                case isRebased = "rebased"
                case isTooBig = "tooBig"
                case repositoryDID = "repo"
                case commit
                case revision = "rev"
                case since
                case blocks
                case operations = "ops"
                case blobs
                case previousData = "prevData"
                case time
            }
        }

        /// A subscription event model representing a repository update.
        ///
        /// - Note: According to the AT Protocol specifications: "Updates the repo to a new state, without
        /// necessarily including that state on the firehose. Used to recover from broken commit streams, data
        /// loss incidents, or in situations where upstream host does not know recent state ofthe repository."
        public struct Sync: Sendable, Codable, Equatable, Hashable {

            /// The sequence number of the message within the stream.
            ///
            /// - Note: According to the AT Protocol specifications: "The stream sequence number of
            /// this message."
            public let sequence: Int

            /// The decentralized identifier (DID) of the message.
            ///
            /// - Note: According to the AT Protocol specifications: "The account this repo event
            /// corresponds to. Must match that in the commit object."
            public let did: String

            /// A Content Addressable aRchive (CAR) file of diff blocks since the prior state, rooted at the
            /// commit block.
            ///
            /// There's a maximum of 2,000,000 bytes.
            ///
            /// - Note: According to the AT Protocol specifications: "CAR file containing the commit, as
            /// a block. The CAR header must include the commit block CID as the first 'root'."
            public let blocks: Data

            /// The commit revision matching the value in the commit object.
            ///
            /// - Note: According to the AT Protocol specifications: "The rev of the commit. This value must
            /// match that in the commit object."
            public let revision: String

            /// The date and time of the event's broadcast.
            ///
            /// - Note: According to the AT Protocol specifications: "Timestamp of when this message was
            /// originally broadcast."
            public let time: Date

            public init(sequence: Int, did: String, blocks: Data, revision: String, time: Date) {
                self.sequence = sequence
                self.did = did
                self.blocks = blocks
                self.revision = revision
                self.time = time
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.sequence = try container.decode(Int.self, forKey: .sequence)
                self.did = try container.decode(String.self, forKey: .did)
                self.blocks = try container.decode(Data.self, forKey: .blocks)
                self.revision = try container.decode(String.self, forKey: .revision)
                self.time = try container.decodeDate(forKey: .time)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.sequence, forKey: .sequence)
                try container.encode(self.did, forKey: .did)
                try container.encode(self.blocks, forKey: .blocks)
                try container.encode(self.revision, forKey: .revision)
                try container.encodeDate(self.time, forKey: .time)
            }

            enum CodingKeys: String, CodingKey {
                case sequence = "seq"
                case did
                case blocks
                case revision = "rev"
                case time
            }
        }

        /// A subscription event model representing a change to an account's identity.
        ///
        /// - Note: According to the AT Protocol specifications: "Represents a change to an account's identity.
        /// Could be an updated handle, signing key, or pds hosting endpoint. Serves as a prod to all downstream
        /// services to refresh their identity cache."
        public struct Identity: Sendable, Codable, Equatable, Hashable {

            /// The sequence number of the message within the stream.
            public let sequence: Int

            /// The decentralized identifier (DID) of the message.
            public let did: String

            /// The date and time of the event's broadcast.
            public let time: Date

            /// The handle of the account.
            ///
            /// - Note: According to the AT Protocol specifications: "The current handle for the account, or
            /// 'handle.invalid' if validation fails. This field is optional, might have been validated or
            /// passed-through from an upstream source. Semantics and behaviors for PDS vs Relay may evolve in
            /// the future; see atproto specs for more details."
            public let handle: String

            public init(sequence: Int, did: String, time: Date, handle: String) {
                self.sequence = sequence
                self.did = did
                self.time = time
                self.handle = handle
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.sequence = try container.decode(Int.self, forKey: .sequence)
                self.did = try container.decode(String.self, forKey: .did)
                self.time = try container.decodeDate(forKey: .time)
                self.handle = try container.decode(String.self, forKey: .handle)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.sequence, forKey: .sequence)
                try container.encode(self.did, forKey: .did)
                try container.encodeDate(self.time, forKey: .time)
                try container.encode(self.handle, forKey: .handle)
            }

            enum CodingKeys: String, CodingKey {
                case sequence = "seq"
                case did
                case time
                case handle
            }
        }

        /// A subscription event model representing a change to an account's status on a host (e.g.: a
        /// Personal Data Server (PDS) or a Relay).
        ///
        /// - Note: According to the AT Protocol specifications: "Represents a change to an account's status on
        /// a host (eg, PDS or Relay). The semantics of this event are that the status is at the host which
        /// emitted the event, not necessarily that at the currently active PDS. Eg, a Relay takedown would emit
        /// a takedown with active=false, even if the PDS is still active."
        public struct Account: Sendable, Codable, Equatable, Hashable {

            /// The sequence number of the message within the stream.
            public let sequence: Int

            /// The decentralized identifier (DID) of the account.
            public let did: String

            /// The date and time of the event's broadcast.
            public let time: Date

            /// Determines whether the account is active.
            ///
            /// - Note: According to the AT Protocol specifications: "Indicates that the account has a
            /// repository which can be fetched from the host that emitted this event."
            public let isActive: Bool

            /// The status of the account.
            ///
            /// - Note: According to the AT Protocol specifications: "If active=false, this optional field
            /// indicates a reason for why the account is not active."
            public let status: Status

            public init(sequence: Int, did: String, time: Date, isActive: Bool, status: Status) {
                self.sequence = sequence
                self.did = did
                self.time = time
                self.isActive = isActive
                self.status = status
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.sequence = try container.decode(Int.self, forKey: .sequence)
                self.did = try container.decode(String.self, forKey: .did)
                self.time = try container.decodeDate(forKey: .time)
                self.isActive = try container.decode(Bool.self, forKey: .isActive)
                self.status = try container.decode(Status.self, forKey: .status)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encode(self.sequence, forKey: .sequence)
                try container.encode(self.did, forKey: .did)
                try container.encodeDate(self.time, forKey: .time)
                try container.encode(self.isActive, forKey: .isActive)
                try container.encode(self.status, forKey: .status)
            }

            enum CodingKeys: String, CodingKey {
                case sequence = "seq"
                case did
                case time
                case isActive = "active"
                case status
            }

            // Enums
            /// The status of the account.
            public enum Status: String, Sendable, Codable, Equatable, Hashable {

                /// The account was taken down.
                case takedown

                /// The account was suspended.
                case suspended

                /// The account was deleted.
                case deleted

                /// The account was deactivated.
                case deactivated

                /// The account was desynchronized.
                case desynchronized

                /// The account was throttled.
                case throttled
            }
        }

        /// A subscription event model representing miscellaneous information.
        public struct Info: Sendable, Codable, Equatable, Hashable {

            /// The identifier for the type of informational message.
            public let name: Name

            /// The message itself. Optional.
            public let message: String?

            public init(name: Name, message: String?) {
                self.name = name
                self.message = message
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.name = try container.decode(Name.self, forKey: .name)
                self.message = try container.decodeIfPresent(String.self, forKey: .message)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.name, forKey: .name)
                try container.encodeIfPresent(self.message, forKey: .message)
            }

            enum CodingKeys: CodingKey {
                case name
                case message
            }

            // Enums
            /// The identifier for the type of informational message.
            public enum Name: String, Sendable, Codable, Equatable, Hashable {

                /// Indicates the requested cursor precedes the server's available backfill window.
                case outdatedCursor = "OutdatedCursor"
            }
        }

        /// A definition model for a repository operation.
        ///
        /// - Note: According to the AT Protocol specifications: "A repo operation, ie a mutation of a
        /// single record."
        public struct RepositoryOperation: Sendable, Codable, Equatable, Hashable {

            /// The repository mutation operation.
            public let action: Action

            /// The record path within the repository, formatted as `<collection>/<record-key>`.
            public let path: String

            /// The Content Identifier (CID) of the repository.
            ///
            /// - Note: According to the AT Protocol specifications: "For creates and updates, the new
            /// record CID. For deletions, null."
            public let cid: String

            /// The Content Identifier's (CID) previous record. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "For updates and deletes, the previous
            /// record CID (required for inductive firehose). For creations, field should not be defined."
            public let previous: String?

            public init(action: Action, path: String, cid: String, previous: String?) {
                self.action = action
                self.path = path
                self.cid = cid
                self.previous = previous
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.action = try container.decode(Action.self, forKey: .action)
                self.path = try container.decode(String.self, forKey: .path)
                self.cid = try container.decode(String.self, forKey: .cid)
                self.previous = try container.decodeIfPresent(String.self, forKey: .previous)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.action, forKey: .action)
                try container.encode(self.path, forKey: .path)
                try container.encode(self.cid, forKey: .cid)
                try container.encodeIfPresent(self.previous, forKey: .previous)
            }

            enum CodingKeys: String, CodingKey {
                case action
                case path
                case cid
                case previous = "prev"
            }

            // Enums
            /// A repository mutation operation.
            public enum Action: String, Sendable, Codable, Equatable, Hashable {

                /// A create operation.
                case create

                /// An update operation.
                case update

                /// A delete operation.
                case delete
            }
        }
    }
}
