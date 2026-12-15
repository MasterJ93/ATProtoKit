//
//  AppBskyGraphDefs.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-19.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.Graph {

    /// A definition model for a basic list view.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/defs.json
    public struct ListViewBasicDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of a user list.
        public let actorURI: String

        /// The CID of a user list.
        public let cid: String

        /// The name of the list.
        ///
        /// - Important: Current maximum length is 64 characters.
        public let name: String

        /// The purpose of the user list.
        public let purpose: ListPurpose

        /// The avatar image URL of the user list. Optional.
        public let avatarImageURL: URL?

        /// The number of items on the list.
        public let listItemCount: Int?

        /// The viewer's state of the user list. Optional.
        public var viewer: ListViewerStateDefinition?

        /// An array of labels attached to the post. Optional.
        public let labels: [ComAtprotoLexicon.Label.LabelDefinition]?

        /// The late time the user list was indexed. Optional.
        public let indexedAt: Date?

        public init(actorURI: String, cid: String, name: String, purpose: ListPurpose, avatarImageURL: URL?, listItemCount: Int?,
                    viewer: ListViewerStateDefinition? = nil, labels: [ComAtprotoLexicon.Label.LabelDefinition]? = nil, indexedAt: Date?) {
            self.actorURI = actorURI
            self.cid = cid
            self.name = name
            self.purpose = purpose
            self.avatarImageURL = avatarImageURL
            self.listItemCount = listItemCount
            self.viewer = viewer
            self.labels = labels
            self.indexedAt = indexedAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.actorURI = try container.decode(String.self, forKey: .actorURI)
            self.cid = try container.decode(String.self, forKey: .cid)
            self.name = try container.decode(String.self, forKey: .name)
            self.purpose = try container.decode(AppBskyLexicon.Graph.ListPurpose.self, forKey: .purpose)
            self.avatarImageURL = try container.decodeIfPresent(URL.self, forKey: .avatarImageURL)
            self.listItemCount = try container.decodeIfPresent(Int.self, forKey: .listItemCount)
            self.viewer = try container.decodeIfPresent(AppBskyLexicon.Graph.ListViewerStateDefinition.self, forKey: .viewer)
            self.labels = try container.decodeIfPresent([ComAtprotoLexicon.Label.LabelDefinition].self, forKey: .labels)
            self.indexedAt = try container.decodeDateIfPresent(forKey: .indexedAt)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.actorURI, forKey: .actorURI)
            try container.encode(self.cid, forKey: .cid)
            try container.encode(self.name, forKey: .name)
            try container.truncatedEncode(self.name, forKey: .name, upToByteLength: 64)
            try container.encode(self.purpose, forKey: .purpose)
            try container.encodeIfPresent(self.avatarImageURL, forKey: .avatarImageURL)
            try container.encodeIfPresent(self.listItemCount, forKey: .listItemCount)
            try container.encodeIfPresent(self.viewer, forKey: .viewer)
            try container.encodeIfPresent(self.labels, forKey: .labels)
            try container.encodeDateIfPresent(self.indexedAt, forKey: .indexedAt)
        }

        enum CodingKeys: String, CodingKey {
            case actorURI = "uri"
            case cid
            case name = "name"
            case purpose = "purpose"
            case avatarImageURL = "avatar"
            case listItemCount
            case viewer
            case labels
            case indexedAt
        }
    }

    /// A definition model for the view of a user list.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/defs.json
    public struct ListViewDefinition: Sendable, Codable, Equatable, Hashable {

        /// The identifier of the lexicon.
        ///
        /// - Warning: The value must not change.
        public let type: String = "app.bsky.graph.defs#listView"
        
        /// The URI of the user list.
        public let uri: String

        /// The CID of the user list.
        public let cid: String

        /// The creator of the user list.
        public let creator: AppBskyLexicon.Actor.ProfileViewDefinition

        /// The name of the user list.
        ///
        /// - Important: Current maximum length is 64 characters.
        public let name: String

        /// The purpose of the user list.
        public let purpose: ListPurpose

        /// The description of the user list. Optional.
        ///
        /// - Important: Current maximum length is 300 characters.
        public var description: String?

        /// An array of facets contained in the post's text. Optional.
        public var descriptionFacets: [AppBskyLexicon.RichText.Facet]?

        /// The avatar image URL of the user list. Optional.
        public var avatarImageURL: URL?

        /// The number of items on the list.
        public let listItemCount: Int?

        /// The viewer's state of the user list. Optional.
        public var viewer: ListViewerStateDefinition?

        /// An array of labels attached to the post. Optional.
        public let labels: [ComAtprotoLexicon.Label.LabelDefinition]?

        /// The late time the user list was indexed.
        public let indexedAt: Date

        public init(uri: String, cid: String, creator: AppBskyLexicon.Actor.ProfileViewDefinition, name: String, purpose: ListPurpose,
            description: String? = nil, descriptionFacets: [AppBskyLexicon.RichText.Facet]? = nil, avatarImageURL: URL? = nil, listItemCount: Int?,
            viewer: ListViewerStateDefinition? = nil, labels: [ComAtprotoLexicon.Label.LabelDefinition]? = nil, indexedAt: Date) {
            self.uri = uri
            self.cid = cid
            self.creator = creator
            self.name = name
            self.purpose = purpose
            self.description = description
            self.descriptionFacets = descriptionFacets
            self.avatarImageURL = avatarImageURL
            self.listItemCount = listItemCount
            self.viewer = viewer
            self.labels = labels
            self.indexedAt = indexedAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
                 
            self.uri = try container.decode(String.self, forKey: .uri)
            self.cid = try container.decode(String.self, forKey: .cid)
            self.creator = try container.decode(AppBskyLexicon.Actor.ProfileViewDefinition.self, forKey: .creator)
            self.name = try container.decode(String.self, forKey: .name)
            self.purpose = try container.decode(AppBskyLexicon.Graph.ListPurpose.self, forKey: .purpose)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.descriptionFacets = try container.decodeIfPresent([AppBskyLexicon.RichText.Facet].self, forKey: .descriptionFacets)
            self.avatarImageURL = try container.decodeIfPresent(URL.self, forKey: .avatarImageURL)
            self.listItemCount = try container.decodeIfPresent(Int.self, forKey: .listItemCount)
            self.viewer = try container.decodeIfPresent(AppBskyLexicon.Graph.ListViewerStateDefinition.self, forKey: .viewer)
            self.labels = try container.decodeIfPresent([ComAtprotoLexicon.Label.LabelDefinition].self, forKey: .labels)
            self.indexedAt = try container.decodeDate(forKey: .indexedAt)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.uri, forKey: .uri)
            try container.encode(self.cid, forKey: .cid)
            try container.encode(self.creator, forKey: .creator)
            try container.truncatedEncode(self.name, forKey: .name, upToByteLength: 64)
            try container.encode(self.purpose, forKey: .purpose)
            try container.truncatedEncodeIfPresent(self.description, forKey: .description, upToCharacterLength: 300, upToByteLength: 3_000)
            try container.encodeIfPresent(self.descriptionFacets, forKey: .descriptionFacets)
            try container.encodeIfPresent(self.avatarImageURL, forKey: .avatarImageURL)
            try container.encodeIfPresent(self.listItemCount, forKey: .listItemCount)
            try container.encodeIfPresent(self.viewer, forKey: .viewer)
            try container.encodeIfPresent(self.labels, forKey: .labels)
            try container.encodeDate(self.indexedAt, forKey: .indexedAt)
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
            case uri
            case cid
            case creator = "creator"
            case name = "name"
            case purpose = "purpose"
            case description = "description"
            case descriptionFacets = "descriptionFacets"
            case avatarImageURL = "avatar"
            case listItemCount
            case viewer
            case labels
            case indexedAt
        }
    }

    /// A definition model for an item with in a user list.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/defs.json
    public struct ListItemViewDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of the user list item.
        public let listItemURI: String

        /// A user in the user list item.
        public let subject: AppBskyLexicon.Actor.ProfileViewDefinition

        /// Indicates whether the user has opted out of appearing in the reference list. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Set to true when the subject has
        /// opted out of appearing in the reference list. Only set when the viewer owns the list."
        public let isSubjectOptedOut: Bool?

        enum CodingKeys: String, CodingKey {
            case listItemURI = "uri"
            case subject
            case isSubjectOptedOut = "subjectOptedOut"
        }
    }

    /// A definition model for a starter pack view.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/defs.json
    public struct StarterPackViewDefinition: Sendable, Codable {

        /// The URI of the starter pack.
        public let uri: String

        /// The content identifier (CID) of the starter pack.
        public let cid: String

        /// The starter pack record itself.
        public let record: UnknownType

        /// The creator of the starter pack.
        public let creator: AppBskyLexicon.Actor.ProfileViewBasicDefinition

        /// A basic list view. Optional.
        public let list: AppBskyLexicon.Graph.ListViewBasicDefinition?

        /// An array of list items. Optional.
        ///
        /// - Important: Current maximum length is 12 items.
        public let listItemsSample: [AppBskyLexicon.Graph.ListItemViewDefinition]?

        /// An array of feeds. Optional.
        ///
        /// - Important: Current maximum length is 3 items.
        public let feeds: [AppBskyLexicon.Feed.GeneratorViewDefinition]?

        /// The number of users that have joined the service through the starter pack within the
        /// last seven days. Optional.
        public let joinedWeekCount: Int?

        /// The total number of users that have joined the service though the
        /// starter pack. Optional.
        public let joinedAllTimeCount: Int?

        /// An array of labels created by the user. Optional.
        public let labels: [ComAtprotoLexicon.Label.LabelDefinition]?

        /// The late time the user list was indexed. Optional.
        public let indexedAt: Date

        public init(uri: String, cid: String, record: UnknownType, creator: AppBskyLexicon.Actor.ProfileViewBasicDefinition,
            list: AppBskyLexicon.Graph.ListViewBasicDefinition?, listItemsSample: [AppBskyLexicon.Graph.ListItemViewDefinition]?,
                    feeds: [AppBskyLexicon.Feed.GeneratorViewDefinition]?, joinedWeekCount: Int?, joinedAllTimeCount: Int?,
                    labels: [ComAtprotoLexicon.Label.LabelDefinition]?, indexedAt: Date) {
            self.uri = uri
            self.cid = cid
            self.record = record
            self.creator = creator
            self.list = list
            self.listItemsSample = listItemsSample
            self.feeds = feeds
            self.joinedWeekCount = joinedWeekCount
            self.joinedAllTimeCount = joinedAllTimeCount
            self.labels = labels
            self.indexedAt = indexedAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.uri = try container.decode(String.self, forKey: .uri)
            self.cid = try container.decode(String.self, forKey: .cid)
            self.record = try container.decode(UnknownType.self, forKey: .record)
            self.creator = try container.decode(AppBskyLexicon.Actor.ProfileViewBasicDefinition.self, forKey: .creator)
            self.list = try container.decodeIfPresent(AppBskyLexicon.Graph.ListViewBasicDefinition.self, forKey: .list)
            self.listItemsSample = try container.decodeIfPresent([AppBskyLexicon.Graph.ListItemViewDefinition].self, forKey: .listItemsSample)
            self.feeds = try container.decodeIfPresent([AppBskyLexicon.Feed.GeneratorViewDefinition].self, forKey: .feeds)
            self.joinedWeekCount = try container.decodeIfPresent(Int.self, forKey: .joinedWeekCount)
            self.joinedAllTimeCount = try container.decodeIfPresent(Int.self, forKey: .joinedAllTimeCount)
            self.labels = try container.decodeIfPresent([ComAtprotoLexicon.Label.LabelDefinition].self, forKey: .labels)
            self.indexedAt = try container.decodeDate(forKey: .indexedAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.uri, forKey: .uri)
            try container.encode(self.cid, forKey: .cid)
            try container.encode(self.record, forKey: .record)
            try container.encode(self.creator, forKey: .creator)
            try container.encodeIfPresent(self.list, forKey: .list)
            try container.truncatedEncodeIfPresent(self.listItemsSample, forKey: .listItemsSample, upToArrayLength: 12)
            try container.truncatedEncodeIfPresent(self.feeds, forKey: .feeds, upToArrayLength: 3)
            try container.encodeIfPresent(self.joinedWeekCount, forKey: .joinedWeekCount)
            try container.encodeIfPresent(self.joinedAllTimeCount, forKey: .joinedAllTimeCount)
            try container.encodeIfPresent(self.labels, forKey: .labels)
            try container.encodeDate(self.indexedAt, forKey: .indexedAt)
        }

        enum CodingKeys: String, CodingKey {
            case uri = "uri"
            case cid = "cid"
            case record
            case creator
            case list
            case listItemsSample
            case feeds
            case joinedWeekCount
            case joinedAllTimeCount
            case labels
            case indexedAt
        }
    }

    /// A definition model for a basic starter pack view.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/defs.json
    public struct StarterPackViewBasicDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of the starter pack.
        public let uri: String

        /// The content identifier (CID) of the starter pack.
        public let cid: String

        /// The starter pack record itself.
        public let record: UnknownType

        /// The creator of the starter pack.
        public let creator: AppBskyLexicon.Actor.ProfileViewBasicDefinition

        /// The number of items in the list.
        public let listItemCount: Int?

        /// The number of users that have joined the service through the starter pack within the
        /// last seven days. Optional.
        public let joinedWeekCount: Int?

        /// The total number of users that have joined the service though the
        /// starter pack. Optional.
        public let joinedAllTimeCount: Int?

        /// An array of labels created by the user. Optional.
        public let labels: [ComAtprotoLexicon.Label.LabelDefinition]?

        /// The late time the user list was indexed. Optional.
        public let indexedAt: Date

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.uri = try container.decode(String.self, forKey: CodingKeys.uri)
            self.cid = try container.decode(String.self, forKey: .cid)
            self.record = try container.decode(UnknownType.self, forKey: .record)
            self.creator = try container.decode(AppBskyLexicon.Actor.ProfileViewBasicDefinition.self, forKey: .creator)
            self.listItemCount = try container.decodeIfPresent(Int.self, forKey: .listItemCount)
            self.joinedWeekCount = try container.decodeIfPresent(Int.self, forKey: .joinedWeekCount)
            self.joinedAllTimeCount = try container.decodeIfPresent(Int.self, forKey: .joinedAllTimeCount)
            self.labels = try container.decodeIfPresent([ComAtprotoLexicon.Label.LabelDefinition].self, forKey: .labels)
            self.indexedAt = try container.decodeDate(forKey: .indexedAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.uri, forKey: .uri)
            try container.encode(self.cid, forKey: .cid)
            try container.encode(self.record, forKey: .record)
            try container.encode(self.creator, forKey: .creator)
            try container.encodeIfPresent(self.listItemCount, forKey: .listItemCount)
            try container.encodeIfPresent(self.joinedWeekCount, forKey: .joinedWeekCount)
            try container.encodeIfPresent(self.joinedAllTimeCount, forKey: .joinedAllTimeCount)
            try container.encodeIfPresent(self.labels, forKey: .labels)
            try container.encodeDate(self.indexedAt, forKey: .indexedAt)
        }

        enum CodingKeys: String, CodingKey {
            case uri
            case cid
            case record
            case creator
            case listItemCount
            case joinedWeekCount
            case joinedAllTimeCount
            case labels
            case indexedAt
        }
    }

    /// A definition model for the user list's purpose.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/defs.json
    public enum ListPurpose: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

        /// A list of actors to apply an aggregate moderation action (mute/block) on.
        ///
        /// - Note: The documentation is taken directly from the lexicon itself.
        case modlist

        /// A list of actors used for curation purposes such as list feeds or interaction gating.
        ///
        /// - Note: The documentation is taken directly from the lexicon itself.
        case curatelist

        /// A list of actors used for only for reference purposes such as within a starter pack.
        ///
        /// - Note: The documentation is taken directly from the lexicon itself.
        case referencelist

        /// An unknown value that the object may contain.
        case unknownValue(String)

        /// Provides the raw string value for encoding, decoding, and comparison.
        public var rawValue: String {
            switch self {
                case .modlist:
                    return "app.bsky.graph.defs#modlist"
                case .curatelist:
                    return "app.bsky.graph.defs#curatelist"
                case .referencelist:
                    return "app.bsky.graph.defs#referencelist"
                case .unknownValue(let value):
                    return value
            }
        }

        public init(rawValue: String) {
            switch rawValue {
                case "app.bsky.graph.defs#modlist":
                    self = .modlist
                case "app.bsky.graph.defs#curatelist":
                    self = .curatelist
                case "app.bsky.graph.defs#referencelist":
                    self = .referencelist
                default:
                    self = .unknownValue(rawValue)
            }
        }
    }

    /// A definition model for a viewer's state of a user list.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/defs.json
    public struct ListViewerStateDefinition: Sendable, Codable, Equatable, Hashable {

        /// Indicates whether the user is muted. Optional.
        public var isMuted: Bool?

        /// The URI of the block record if the user has blocked the user list. Optional.
        public var blockedURI: String?

        /// The URI of the user's reference list opt-out record for the reference list. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The authenticated viewer's
        /// app.bsky.graph.referencelistoptout record URI for this reference list. Only set for
        /// reference lists. A client can delete this record to undo the opt-out."
        public var referenceListOptOutURI: String?

        enum CodingKeys: String, CodingKey {
            case isMuted = "muted"
            case blockedURI = "blocked"
            case referenceListOptOutURI = "referenceListOptOut"
        }
    }

    /// A definition model for a user that may not have been found in the user list.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/defs.json
    public struct NotFoundActorDefinition: Sendable, Codable {

        /// The URI of the user.
        ///
        /// - Note: According to the AT Protocol specifications: "indicates that a handle or DID
        /// could not be resolved".
        public let actorURI: String

        /// Indicates whether the user is not found.
        public let isNotFound: Bool

        enum CodingKeys: String, CodingKey {
            case actorURI = "actor"
            case isNotFound = "notFound"
        }
    }

    /// A definition model for a graph relationship between two user accounts.
    ///
    /// - Note: According to the AT Protocol specifications: "lists the bi-directional graph
    /// relationships between one actor (not indicated in the object), and the target actors (the
    /// DID included in the object)"
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/defs.json
    public struct RelationshipDefinition: Sendable, Codable {

        /// The decentralized identifier (DID) of the target user.
        public let actorDID: String

        /// The URI of the follow record, if the first user is following the target user. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "if the actor follows this DID, this
        /// is the AT-URI of the follow record"
        public let followingURI: String?

        /// The URI of the follow record, if the target user is following the first user. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "if the actor is followed by this
        /// DID, contains the AT-URI of the follow record"
        public let followedByURI: String?

        /// The URI of the block record, if the first user is blocking the target user. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "if the actor blocks this DID, this
        /// is the AT-URI of the block record"
        public let blockingURI: String?

        /// The URI of the block record, if the target user is blocking the first user. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "if the actor is blocked by this
        /// DID, contains the AT-URI of the block record"
        public let blockedByURI: String?

        /// The URI of the list block record, if the first user is blocking the target user via a
        /// block list. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "if the actor blocks this DID via a
        /// block list, this is the AT-URI of the listblock record"
        public let blockingByListURI: String?

        /// The URI of the list block record, if the target user is blocking the first user via a
        /// block list. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "if the actor is blocked by this
        /// DID via a block list, contains the AT-URI of the listblock record"
        public let blockedByListURI: String?

        enum CodingKeys: String, CodingKey {
            case actorDID = "did"
            case followingURI = "following"
            case followedByURI = "followedBy"
            case blockingURI = "blocking"
            case blockedByURI = "blockedBy"
            case blockingByListURI = "blockingByList"
            case blockedByListURI = "blockedByList"
        }
    }
}
