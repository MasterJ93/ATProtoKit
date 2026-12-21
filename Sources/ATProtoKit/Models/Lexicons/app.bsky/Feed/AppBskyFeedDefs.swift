//
//  AppBskyFeedDefs.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-18.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.Feed {

    /// A definition model for a post view.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct PostViewDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of the post.
        public let uri: String

        /// The CID hash of the post.
        public let cid: String

        /// The author of the post. This will give the basic details of the post author.
        public let author: AppBskyLexicon.Actor.ProfileViewBasicDefinition

        /// The record data itself.
        public let record: UnknownType

        /// An embed view of a specific type. Optional.
        public var embed: EmbedUnion?

        /// The number of replies in the post. Optional.
        public let replyCount: Int?

        /// The number of bookmarks.
        public let bookmarkCount: Int?

        /// The number of reposts in the post. Optional.
        public let repostCount: Int?

        /// The number of likes in the post. Optional.
        public let likeCount: Int?

        /// The number of quote posts in the post. Optional.
        public let quoteCount: Int?

        /// The approximate number of times the post has been viewed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Approximate number of times the post
        /// has been viewed. Only included in authenticated responses to the post's author when eligible
        /// to see the count. Counts less than 100 are omitted."
        public let viewCount: Int?

        /// The last time the post has been indexed.
        public let indexedAt: Date

        /// The date and time the version of the post in this view was indexed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Present if the post has been
        /// edited. Timestamp when the version of the post in this view was indexed. indexedAt is
        /// unchanged by edits."
        public let editedAt: Date?

        /// The viewer's interaction with the post. Optional.
        public let viewer: ViewerStateDefinition?

        /// An array of labels attached to the post. Optional.
        public let labels: [ComAtprotoLexicon.Label.LabelDefinition]?

        /// The ruleset of who can reply to the post. Optional.
        public let threadgate: ThreadgateViewDefinition?

        /// An internal object used for debugging. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Debug information for internal development."
        public let debug: UnknownType?
        
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.uri = try container.decode(String.self, forKey: .uri)
            self.cid = try container.decode(String.self, forKey: .cid)
            self.author = try container.decode(AppBskyLexicon.Actor.ProfileViewBasicDefinition.self, forKey: .author)
            self.record = try container.decode(UnknownType.self, forKey: .record)
            self.embed = try container.decodeIfPresent(EmbedUnion.self, forKey: .embed)
            self.replyCount = try container.decodeIfPresent(Int.self, forKey: .replyCount)
            self.bookmarkCount = try container.decodeIfPresent(Int.self, forKey: .bookmarkCount)
            self.repostCount = try container.decodeIfPresent(Int.self, forKey: .repostCount)
            self.likeCount = try container.decodeIfPresent(Int.self, forKey: .likeCount)
            self.quoteCount = try container.decodeIfPresent(Int.self, forKey: .quoteCount)
            self.viewCount = try container.decodeIfPresent(Int.self, forKey: .viewCount)
            self.indexedAt = try container.decodeDate(forKey: .indexedAt)
            self.editedAt = try container.decodeDateIfPresent(forKey: .editedAt)
            self.viewer = try container.decodeIfPresent(AppBskyLexicon.Feed.ViewerStateDefinition.self, forKey: .viewer)
            self.labels = try container.decodeIfPresent([ComAtprotoLexicon.Label.LabelDefinition].self, forKey: .labels)
            self.threadgate = try container.decodeIfPresent(AppBskyLexicon.Feed.ThreadgateViewDefinition.self, forKey: .threadgate)
            self.debug = try container.decodeIfPresent(UnknownType.self, forKey: .debug)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.uri, forKey: .uri)
            try container.encode(self.cid, forKey: .cid)
            try container.encode(self.author, forKey: .author)
            try container.encode(self.record, forKey: .record)
            try container.encodeIfPresent(self.embed, forKey: .embed)
            try container.encodeIfPresent(self.replyCount, forKey: .replyCount)
            try container.encodeIfPresent(self.bookmarkCount, forKey: .bookmarkCount)
            try container.encodeIfPresent(self.repostCount, forKey: .repostCount)
            try container.encodeIfPresent(self.likeCount, forKey: .likeCount)
            try container.encodeIfPresent(self.quoteCount, forKey: .quoteCount)
            try container.encodeIfPresent(self.viewCount, forKey: .viewCount)
            try container.encodeDateIfPresent(self.indexedAt, forKey: .indexedAt)
            try container.encodeDateIfPresent(self.editedAt, forKey: .editedAt)
            try container.encodeIfPresent(self.viewer, forKey: .viewer)
            try container.encodeIfPresent(self.labels, forKey: .labels)
            try container.encodeIfPresent(self.threadgate, forKey: .threadgate)
            try container.encodeIfPresent(self.debug, forKey: .debug)
        }

        enum CodingKeys: CodingKey {
            case uri
            case cid
            case author
            case record
            case embed
            case replyCount
            case bookmarkCount
            case repostCount
            case likeCount
            case quoteCount
            case viewCount
            case indexedAt
            case editedAt
            case viewer
            case labels
            case threadgate
            case debug
        }

        // Unions
        /// An embed view of a specific type.
        public enum EmbedUnion: ATUnionProtocol, Equatable, Hashable {

            /// The view of an image embed.
            case embedImagesView(AppBskyLexicon.Embed.ImagesDefinition.View)

            /// The view of a video embed.
            case embedVideoView(AppBskyLexicon.Embed.VideoDefinition.View)

            /// The view of an external embed.
            case embedExternalView(AppBskyLexicon.Embed.ExternalDefinition.View)

            /// The view of a record embed.
            case embedRecordView(AppBskyLexicon.Embed.RecordDefinition.View)

            /// The view of a record embed alongside an embed of some compatible media.
            case embedRecordWithMediaView(AppBskyLexicon.Embed.RecordWithMediaDefinition.View)

            /// The view of a gallery embed.
            case embedGalleryView(AppBskyLexicon.Embed.GalleryDefinition.View)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.embed.images#view":
                        self = .embedImagesView(try AppBskyLexicon.Embed.ImagesDefinition.View(from: decoder))
                    case "app.bsky.embed.video#view":
                        self = .embedVideoView(try AppBskyLexicon.Embed.VideoDefinition.View(from: decoder))
                    case "app.bsky.embed.external#view":
                        self = .embedExternalView(try AppBskyLexicon.Embed.ExternalDefinition.View(from: decoder))
                    case "app.bsky.embed.record#view":
                        self = .embedRecordView(try AppBskyLexicon.Embed.RecordDefinition.View(from: decoder))
                    case "app.bsky.embed.recordWithMedia#view":
                        self = .embedRecordWithMediaView(try AppBskyLexicon.Embed.RecordWithMediaDefinition.View(from: decoder))
                    case "app.bsky.embed.gallery#view":
                        self = .embedGalleryView(try AppBskyLexicon.Embed.GalleryDefinition.View(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .embedImagesView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.embed.images#view", forKey: .type)
                        try value.encode(to: encoder)
                    case .embedVideoView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.embed.video#view", forKey: .type)
                        try value.encode(to: encoder)
                    case .embedExternalView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.embed.external#view", forKey: .type)
                        try value.encode(to: encoder)
                    case .embedRecordView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.embed.record#view", forKey: .type)
                        try value.encode(to: encoder)
                    case .embedRecordWithMediaView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.embed.recordWithMedia#view", forKey: .type)
                        try value.encode(to: encoder)
                    case .embedGalleryView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.embed.gallery#view", forKey: .type)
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

    /// A definition model for a viewer state.
    ///
    /// - Note: According to the AT Protocol specifications: "Metadata about the requesting
    /// account's relationship with the subject content. Only has meaningful content for
    /// authed requests."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct ViewerStateDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of the requesting account's repost of the subject account's post. Optional.
        public let repostURI: String?

        /// The URI of the requesting account's like of the subject account's post. Optional.
        public let likeURI: String?

        /// Indicates whether the thread has been bookmarked. Optional.
        public let isBookmarked: Bool?

        /// Indicates whether the thread has been muted. Optional.
        public let isThreadMuted: Bool?

        /// Indicates whether the requesting account can reply to the account's post. Optional.
        public let areRepliesDisabled: Bool?

        /// Indicates whether the post can be embedded. Optional.
        public let isEmbeddingDisabled: Bool?

        /// Indicates whether the post record is pinned. Optional.
        public let isPinned: Bool?
        
        /// This property is present only in selected cases, as an optimization.
        public let knownLikers: KnownLikers?

        public init(repostURI: String?, likeURI: String?, isBookmarked: Bool?, isThreadMuted: Bool?, areRepliesDisabled: Bool?, isEmbeddingDisabled: Bool?, isPinned: Bool?, knownLikers: KnownLikers? = nil) {
            self.repostURI = repostURI
            self.likeURI = likeURI
            self.isBookmarked = isBookmarked
            self.isThreadMuted = isThreadMuted
            self.areRepliesDisabled = areRepliesDisabled
            self.isEmbeddingDisabled = isEmbeddingDisabled
            self.isPinned = isPinned
            self.knownLikers = knownLikers
        }
        
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.repostURI = try container.decodeIfPresent(String.self, forKey: .repostURI)
            self.likeURI = try container.decodeIfPresent(String.self, forKey: .likeURI)
            self.isBookmarked = try container.decodeIfPresent(Bool.self, forKey: .isBookmarked)
            self.isThreadMuted = try container.decodeIfPresent(Bool.self, forKey: .isThreadMuted)
            self.areRepliesDisabled = try container.decodeIfPresent(Bool.self, forKey: .areRepliesDisabled)
            self.isEmbeddingDisabled = try container.decodeIfPresent(Bool.self, forKey: .isEmbeddingDisabled)
            self.isPinned = try container.decodeIfPresent(Bool.self, forKey: .isPinned)
            self.knownLikers = try container.decodeIfPresent(KnownLikers.self, forKey: .knownLikers)
        }
        
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.repostURI, forKey: .repostURI)
            try container.encodeIfPresent(self.likeURI, forKey: .likeURI)
            try container.encodeIfPresent(self.isBookmarked, forKey: .isBookmarked)
            try container.encodeIfPresent(self.isThreadMuted, forKey: .isThreadMuted)
            try container.encodeIfPresent(self.areRepliesDisabled, forKey: .areRepliesDisabled)
            try container.encodeIfPresent(self.isEmbeddingDisabled, forKey: .isEmbeddingDisabled)
            try container.encodeIfPresent(self.isPinned, forKey: .isPinned)
            try container.encodeIfPresent(self.knownLikers, forKey: .knownLikers)
        }
        
        enum CodingKeys: String, CodingKey {
            case repostURI = "repost"
            case likeURI = "like"
            case isBookmarked = "bookmarked"
            case isThreadMuted = "threadMuted"
            case areRepliesDisabled = "replyDisabled"
            case isEmbeddingDisabled = "embeddingDisabled"
            case isPinned = "pinned"
            case knownLikers
        }
    }

    /// A definition model for metadata about this post's likers whom you also follow.
    ///
    /// - Note: According to the AT Protocol specifications: "The post's likers whom you also follow."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct KnownLikers: Sendable, Codable, Equatable, Hashable {
        
        /// The number of likers whom you also follow.
        public let count: Int
        
        /// An array of likers whom you also follow.
        ///
        /// - Note: Current maximum length is 5 items.
        public let actors: [AppBskyLexicon.Actor.ProfileViewBasicDefinition]
        
        public init(count: Int, actors: [AppBskyLexicon.Actor.ProfileViewBasicDefinition]) {
            self.count = count
            self.actors = actors
        }
        
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.count = try container.decode(Int.self, forKey: .count)
            self.actors = try container.decode([AppBskyLexicon.Actor.ProfileViewBasicDefinition].self, forKey: .actors)
        }
        
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(self.count, forKey: .count)
            try container.truncatedEncode(self.actors, forKey: .actors, upToArrayLength: 5)
        }
        
        enum CodingKeys: CodingKey {
            case count
            case actors
        }
    }
    
    /// A definition model for metadata about this post in the thread context.
    ///
    /// - Note: According to the AT Protocol specifications: "Metadata about this post within the context of the thread it is in."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct ThreadContextDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of the root author's like record.
        public let rootAuthorLike: String?
        
        public init(rootAuthorLike: String?) {
            self.rootAuthorLike = rootAuthorLike
        }
        
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.rootAuthorLike = try container.decodeIfPresent(String.self, forKey: .rootAuthorLike)
        }
        
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeIfPresent(self.rootAuthorLike, forKey: .rootAuthorLike)
        }
        
        public enum CodingKeys: CodingKey {
            case rootAuthorLike
        }
    }

    /// A definition model for a feed's view.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct FeedViewPostDefinition: Sendable, Codable, Equatable, Hashable {

        /// The post contained in a feed.
        public let post: PostViewDefinition

        /// The reply reference for the post, if it's a reply. Optional.
        public let reply: ReplyReferenceDefinition?

        /// The 1-indexed position of this post within the contiguous original post (OP) thread.
        /// Only present when this post is part of the original post (OP) thread.
        public let opThreadPostIndex: Int?
        
        /// The total number of posts in the contiguous original post thread that this post belongs to.
        /// Only present when this post is part of the original post (OP) thread.
        public let opThreadPostCount: Int?
        
        /// Determines whether the repost is a normal repost or pinned. Optional.
        public let reason: ReasonUnion?

        /// The feed generator's context. Optional
        ///
        /// - Important: Current maximum length is 2,000 characters (these are raw characters).
        ///
        /// - Note: According to the AT Protocol specifications: "Context provided by
        /// feed generator that may be passed back alongside interactions."
        public let feedContext: String?

        /// An interaction identifier that may be given upon an interaction.
        ///
        /// - Note: According to the AT Protocol specifications: "Unique identifier per request that may be
        /// passed back alongside interactions."
        public let requestID: String?

        public init(post: PostViewDefinition, reply: ReplyReferenceDefinition? = nil, opThreadPostIndex: Int? = nil, opThreadPostCount: Int? = nil, reason: ReasonUnion? = nil, feedContext: String? = nil, requestID: String? = nil) {
            self.post = post
            self.reply = reply
            self.opThreadPostIndex = opThreadPostIndex
            self.opThreadPostCount = opThreadPostCount
            self.reason = reason
            self.feedContext = feedContext
            self.requestID = requestID
        }
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.post = try container.decode(AppBskyLexicon.Feed.PostViewDefinition.self, forKey: .post)
            self.reply = try container.decodeIfPresent(ReplyReferenceDefinition.self, forKey: .reply)
            self.opThreadPostIndex = try container.decodeIfPresent(Int.self, forKey: .opThreadPostIndex)
            self.opThreadPostCount = try container.decodeIfPresent(Int.self, forKey: .opThreadPostCount)
            self.reason = try container.decodeIfPresent(AppBskyLexicon.Feed.FeedViewPostDefinition.ReasonUnion.self, forKey: .reason)
            self.feedContext = try container.decodeIfPresent(String.self, forKey: .feedContext)
            self.requestID = try container.decodeIfPresent(String.self, forKey: .requestID)
        }
        
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.post, forKey: .post)
            try container.encodeIfPresent(self.reply, forKey: .reply)
            try container.encodeIfPresent(self.opThreadPostIndex, forKey: .opThreadPostIndex)
            try container.encodeIfPresent(self.opThreadPostCount, forKey: .opThreadPostCount)
            try container.encodeIfPresent(self.reason, forKey: .reason)
            try container.truncatedEncodeIfPresent(self.feedContext, forKey: .feedContext, upToByteLength: 2_000)
            try container.truncatedEncodeIfPresent(self.requestID, forKey: .requestID, upToByteLength: 100)
        }

        public enum CodingKeys: String, CodingKey {
            case post
            case reply
            case opThreadPostIndex
            case opThreadPostCount
            case reason
            case feedContext
            case requestID = "reqId"
        }

        // Unions
        /// Determines whether the repost is a normal repost or pinned.
        public enum ReasonUnion: ATUnionProtocol, Equatable, Hashable {

            /// A very stripped down version of a repost.
            case reasonRepost(AppBskyLexicon.Feed.ReasonRepostDefinition)

            /// A marker for pinned posts.
            case reasonPin(AppBskyLexicon.Feed.ReasonPinDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.feed.defs#reasonRepost":
                        self = .reasonRepost(try AppBskyLexicon.Feed.ReasonRepostDefinition(from: decoder))
                    case "app.bsky.feed.defs#reasonPin":
                        self = .reasonPin(try AppBskyLexicon.Feed.ReasonPinDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .reasonRepost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#reasonRepost", forKey: .type)
                        try value.encode(to: encoder)
                    case .reasonPin(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#reasonPin", forKey: .type)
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

    /// A definition model for a reply reference.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct ReplyReferenceDefinition: Sendable, Codable, Equatable, Hashable {

        /// The original post of the thread.
        public let root: RootUnion

        /// The direct post that the user's post is replying to.
        ///
        /// If `parent` and `root` are identical, the post is a direct reply to the
        /// original post of the thread.
        public let parent: ParentUnion

        /// The author of the parent's post. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "When parent is a reply to another
        /// post, this is the author of that post."
        public let grandparentAuthor: AppBskyLexicon.Actor.ProfileViewBasicDefinition?

        public init(root: RootUnion, parent: ParentUnion, grandparentAuthor: AppBskyLexicon.Actor.ProfileViewBasicDefinition?) {
            self.root = root
            self.parent = parent
            self.grandparentAuthor = grandparentAuthor
        }
        
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.root = try container.decode(AppBskyLexicon.Feed.ReplyReferenceDefinition.RootUnion.self, forKey: .root)
            self.parent = try container.decode(AppBskyLexicon.Feed.ReplyReferenceDefinition.ParentUnion.self, forKey: .parent)
            self.grandparentAuthor = try container.decodeIfPresent(AppBskyLexicon.Actor.ProfileViewBasicDefinition.self, forKey: .grandparentAuthor)
        }
        
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.root, forKey: .root)
            try container.encode(self.parent, forKey: .parent)
            try container.encodeIfPresent(self.grandparentAuthor, forKey: .grandparentAuthor)
        }
 
        enum CodingKeys: CodingKey {
            case root
            case parent
            case grandparentAuthor
        }
        
        // Unions
        /// The original post of the thread.
        public enum RootUnion: ATUnionProtocol, Equatable, Hashable {

            /// The view of a post.
            case postView(AppBskyLexicon.Feed.PostViewDefinition)

            /// The view of a post that may not have been found.
            case notFoundPost(AppBskyLexicon.Feed.NotFoundPostDefinition)

            /// The view of a post that's been blocked by the post author.
            case blockedPost(AppBskyLexicon.Feed.BlockedPostDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.feed.defs#postView":
                        self = .postView(try AppBskyLexicon.Feed.PostViewDefinition(from: decoder))
                    case "app.bsky.feed.defs#notFoundPost":
                        self = .notFoundPost(try AppBskyLexicon.Feed.NotFoundPostDefinition(from: decoder))
                    case "app.bsky.feed.defs#blockedPost":
                        self = .blockedPost(try AppBskyLexicon.Feed.BlockedPostDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .postView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#postView", forKey: .type)
                        try value.encode(to: encoder)
                    case .notFoundPost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#notFoundPost", forKey: .type)
                        try value.encode(to: encoder)
                    case .blockedPost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#blockedPost", forKey: .type)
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

        /// The direct post that the user's post is replying to.
        public enum ParentUnion: ATUnionProtocol, Equatable, Hashable {

            /// The view of a post.
            case postView(AppBskyLexicon.Feed.PostViewDefinition)

            /// The view of a post that may not have been found.
            case notFoundPost(AppBskyLexicon.Feed.NotFoundPostDefinition)

            /// The view of a post that's been blocked by the post author.
            case blockedPost(AppBskyLexicon.Feed.BlockedPostDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.feed.defs#postView":
                        self = .postView(try AppBskyLexicon.Feed.PostViewDefinition(from: decoder))
                    case "app.bsky.feed.defs#notFoundPost":
                        self = .notFoundPost(try AppBskyLexicon.Feed.NotFoundPostDefinition(from: decoder))
                    case "app.bsky.feed.defs#blockedPost":
                        self = .blockedPost(try AppBskyLexicon.Feed.BlockedPostDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .postView(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#postView", forKey: .type)
                        try value.encode(to: encoder)
                    case .notFoundPost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#notFoundPost", forKey: .type)
                        try value.encode(to: encoder)
                    case .blockedPost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#blockedPost", forKey: .type)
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

    /// A definition model for a very stripped down version of a repost.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct ReasonRepostDefinition: Sendable, Codable, Equatable, Hashable {

        /// The basic details of the user who reposted the post.
        public let by: AppBskyLexicon.Actor.ProfileViewBasicDefinition

        /// The URI of the repost. Optional.
        public let uri: String?

        /// The CID of the repost. Optional.
        public let cid: String?

        /// The date and time the repost was last indexed.
        public let indexedAt: Date

        public init(by: AppBskyLexicon.Actor.ProfileViewBasicDefinition, uri: String? = nil, cid: String? = nil, indexedAt: Date) {
            self.by = by
            self.uri = uri
            self.cid = cid
            self.indexedAt = indexedAt
        }
        
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.by = try container.decode(AppBskyLexicon.Actor.ProfileViewBasicDefinition.self, forKey: .by)
            self.uri = try container.decodeIfPresent(String.self, forKey: .uri)
            self.cid = try container.decodeIfPresent(String.self, forKey: .cid)
            self.indexedAt = try container.decodeDate(forKey: .indexedAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.by, forKey: .by)
            try container.encodeIfPresent(self.uri, forKey: .uri)
            try container.encodeIfPresent(self.cid, forKey: .cid)
            try container.encodeDate(self.indexedAt, forKey: .indexedAt)
        }

        enum CodingKeys: CodingKey {
            case by
            case uri
            case cid
            case indexedAt
        }
    }

    /// A definition model for a marker for pinned posts.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct ReasonPinDefinition: Sendable, Codable, Equatable, Hashable {}

    /// A definition model for a hydrated version of a repost.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct ThreadViewPostDefinition: Sendable, Codable, Equatable, Hashable {

        /// The post contained in a thread.
        public let post: PostViewDefinition

        /// The direct post that the user's post is replying to. Optional.
        public let parent: ParentUnion?

        /// An array of posts of various types. Optional.
        public let replies: [RepliesUnion]?

        /// The context of the thread view. Optional.
        public let threadContext: ThreadContextDefinition?

        public init(post: PostViewDefinition, parent: ParentUnion?, replies: [RepliesUnion]?, threadContext: ThreadContextDefinition?) {
            self.post = post
            self.parent = parent
            self.replies = replies
            self.threadContext = threadContext
        }
        
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.post = try container.decode(AppBskyLexicon.Feed.PostViewDefinition.self, forKey: .post)
            self.parent = try container.decodeIfPresent(AppBskyLexicon.Feed.ThreadViewPostDefinition.ParentUnion.self, forKey: .parent)
            self.replies = try container.decodeIfPresent([AppBskyLexicon.Feed.ThreadViewPostDefinition.RepliesUnion].self, forKey: .replies)
            self.threadContext = try container.decodeIfPresent(AppBskyLexicon.Feed.ThreadContextDefinition.self, forKey: .threadContext)
        }
        
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.post, forKey: .post)
            try container.encodeIfPresent(self.parent, forKey: .parent)
            try container.encodeIfPresent(self.replies, forKey: .replies)
            try container.encodeIfPresent(self.threadContext, forKey: .threadContext)
        }
 
        public enum CodingKeys: CodingKey {
            case post
            case parent
            case replies
            case threadContext
        }
        
        // Unions
        /// The direct post that the user's post is replying to.
        public indirect enum ParentUnion: ATUnionProtocol, Equatable, Hashable {

            /// The view of a post.
            case threadViewPost(AppBskyLexicon.Feed.ThreadViewPostDefinition)

            /// The view of a post that may not have been found.
            case notFoundPost(AppBskyLexicon.Feed.NotFoundPostDefinition)

            /// The view of a post that's been blocked by the post author.
            case blockedPost(AppBskyLexicon.Feed.BlockedPostDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.feed.defs#threadViewPost":
                        self = .threadViewPost(try AppBskyLexicon.Feed.ThreadViewPostDefinition(from: decoder))
                    case "app.bsky.feed.defs#notFoundPost":
                        self = .notFoundPost(try AppBskyLexicon.Feed.NotFoundPostDefinition(from: decoder))
                    case "app.bsky.feed.defs#blockedPost":
                        self = .blockedPost(try AppBskyLexicon.Feed.BlockedPostDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .threadViewPost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#threadViewPost", forKey: .type)
                        try value.encode(to: encoder)
                    case .notFoundPost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#notFoundPost", forKey: .type)
                        try value.encode(to: encoder)
                    case .blockedPost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#blockedPost", forKey: .type)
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

        /// An array of posts of various types. Optional.
        public indirect enum RepliesUnion: ATUnionProtocol, Equatable, Hashable {

            /// The view of a post.
            case threadViewPost(AppBskyLexicon.Feed.ThreadViewPostDefinition)

            /// The view of a post that may not have been found.
            case notFoundPost(AppBskyLexicon.Feed.NotFoundPostDefinition)

            /// The view of a post that's been blocked by the post author.
            case blockedPost(AppBskyLexicon.Feed.BlockedPostDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.feed.defs#threadViewPost":
                        self = .threadViewPost(try AppBskyLexicon.Feed.ThreadViewPostDefinition(from: decoder))
                    case "app.bsky.feed.defs#notFoundPost":
                        self = .notFoundPost(try AppBskyLexicon.Feed.NotFoundPostDefinition(from: decoder))
                    case "app.bsky.feed.defs#blockedPost":
                        self = .blockedPost(try AppBskyLexicon.Feed.BlockedPostDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: Encoder) throws {
                switch self {
                    case .threadViewPost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#threadViewPost", forKey: .type)
                        try value.encode(to: encoder)
                    case .notFoundPost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#notFoundPost", forKey: .type)
                        try value.encode(to: encoder)
                    case .blockedPost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#blockedPost", forKey: .type)
                        try value.encode(to: encoder)
                    case .unknown(_, let dictionary):
                        var singleValueContainer = encoder.singleValueContainer()
                        try singleValueContainer.encode(dictionary)
                }
            }

            public enum CodingKeys: String, CodingKey {
                case type = "$type"
            }
        }
    }

    /// A definition model for a post that may not have been found.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct NotFoundPostDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of the post.
        public let feedURI: String

        /// Indicates whether the post wasn't found. Defaults to `true`.
        public let isNotFound: Bool = true

        public init(feedURI: String) {
            self.feedURI = feedURI
        }
        
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.feedURI = try container.decode(String.self, forKey: .feedURI)
        }
        
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(self.feedURI, forKey: .feedURI)
            try container.encode(self.isNotFound, forKey: .isNotFound)
        }
        
        public enum CodingKeys: String, CodingKey {
            case feedURI = "uri"
            case isNotFound = "notFound"
        }
    }

    /// A definition model for a post that may have been blocked.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct BlockedPostDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of the post.
        public let feedURI: String

        /// Indicates whether this post has been blocked from the user. Defaults to `true`.
        public let isBlocked: Bool

        /// The author of the post.
        public let author: BlockedAuthorDefinition

        public init(feedURI: String, isBlocked: Bool, author: BlockedAuthorDefinition) {
            self.feedURI = feedURI
            self.isBlocked = isBlocked
            self.author = author
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.feedURI = try container.decode(String.self, forKey: .feedURI)
            self.isBlocked = (try? container.decode(Bool.self, forKey: .isBlocked)) ?? true
            self.author = try container.decode(BlockedAuthorDefinition.self, forKey: .author)
        }

        public enum CodingKeys: String, CodingKey {
            case feedURI = "uri"
            case isBlocked = "blocked"
            case author
        }
    }

    /// A definition model for a blocked author.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct BlockedAuthorDefinition: Sendable, Codable, Equatable, Hashable {

        /// The decentralized identifier (DID)  of the author.
        public let did: String

        /// The viewer state of the user. Optional.
        public let viewer: AppBskyLexicon.Actor.ViewerStateDefinition?

        public init(did: String, viewer: AppBskyLexicon.Actor.ViewerStateDefinition?) {
            self.did = did
            self.viewer = viewer
        }
        
        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.did = try container.decode(String.self, forKey: .did)
            self.viewer = try container.decodeIfPresent(AppBskyLexicon.Actor.ViewerStateDefinition.self, forKey: .viewer)
        }
        
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(self.did, forKey: .did)
            try container.encodeIfPresent(self.viewer, forKey: .viewer)
        }
        
        public enum CodingKeys: CodingKey {
            case did
            case viewer
        }
    }

    /// A definition model for a feed geneator.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct GeneratorViewDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of the feed generator.
        public let feedURI: String

        /// The CID hash of the feed generator.
        public let cid: String

        /// The decentralized identifier (DID) of the feed generator.
        public let feedDID: String

        /// The author of the feed generator.
        public let creator: AppBskyLexicon.Actor.ProfileViewDefinition

        /// The display name of the feed generator.
        public let displayName: String

        /// The description of the feed generator. Optional.
        ///
        /// - Important: Current maximum length is 300 characters.
        public let description: String?

        /// An array of the facets within the feed generator's description.
        public let descriptionFacets: [AppBskyLexicon.RichText.Facet]?

        /// The avatar image URL of the feed generator.
        public let avatarImageURL: URL?

        /// The number of likes for the feed generator.
        public let likeCount: Int?

        /// Indicates whether the feed generator can accept interactions.
        ///
        /// - Note: According to the AT Protocol specifications: "Context that will be passed
        /// through to client and may be passed to feed generator back alongside interactions."
        public let canAcceptInteractions: Bool?

        /// An array of labels. Optional.
        public let labels: [ComAtprotoLexicon.Label.LabelDefinition]?

        /// The viewer's state for the feed generator. Optional.
        public let viewer: GeneratorViewerStateDefinition?

        /// The content mode of the feed generator. Optional.
        public let contentMode: ContentMode?

        /// The last time the feed generator was indexed.
        public let indexedAt: Date

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.feedURI = try container.decode(String.self, forKey: .feedURI)
            self.cid = try container.decode(String.self, forKey: .cid)
            self.feedDID = try container.decode(String.self, forKey: .feedDID)
            self.creator = try container.decode(AppBskyLexicon.Actor.ProfileViewDefinition.self, forKey: .creator)
            self.displayName = try container.decode(String.self, forKey: .displayName)
            self.description = try container.decodeIfPresent(String.self, forKey: .description)
            self.descriptionFacets = try container.decodeIfPresent([AppBskyLexicon.RichText.Facet].self, forKey: .descriptionFacets)
            self.avatarImageURL = try container.decodeIfPresent(URL.self, forKey: .avatarImageURL)
            self.likeCount = try container.decodeIfPresent(Int.self, forKey: .likeCount)
            self.canAcceptInteractions = try container.decodeIfPresent(Bool.self, forKey: .canAcceptInteractions)
            self.labels = try container.decodeIfPresent([ComAtprotoLexicon.Label.LabelDefinition].self, forKey: .labels)
            self.viewer = try container.decodeIfPresent(AppBskyLexicon.Feed.GeneratorViewerStateDefinition.self, forKey: .viewer)
            self.contentMode = try container.decodeIfPresent(ContentMode.self, forKey: .contentMode)
            self.indexedAt = try container.decodeDate(forKey: .indexedAt)
        }

        public func encode(to encoder: Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.feedURI, forKey: .feedURI)
            try container.encode(self.cid, forKey: .cid)
            try container.encode(self.feedDID, forKey: .feedDID)
            try container.encode(self.creator, forKey: .creator)
            try container.encode(self.displayName, forKey: .displayName)
            try container.truncatedEncodeIfPresent(self.description, forKey: .description, upToCharacterLength: 300, upToByteLength: 3_000)
            try container.encodeIfPresent(self.descriptionFacets, forKey: .descriptionFacets)
            try container.encodeIfPresent(self.avatarImageURL, forKey: .avatarImageURL)

            // Assuming `likeCount` is not nil, only encode it if it's 0 or higher
            if let likeCount = self.likeCount, likeCount >= 0 {
                try container.encode(likeCount, forKey: .likeCount)
            }
            try container.encodeIfPresent(self.canAcceptInteractions, forKey: .canAcceptInteractions)
            try container.encodeIfPresent(self.labels, forKey: .labels)
            try container.encodeIfPresent(self.viewer, forKey: .viewer)
            try container.encodeIfPresent(self.contentMode, forKey: .contentMode)
            try container.encodeDateIfPresent(self.indexedAt, forKey: .indexedAt)
        }

        public enum CodingKeys: String, CodingKey {
            case feedURI = "uri"
            case cid
            case feedDID = "did"
            case creator
            case displayName
            case description
            case descriptionFacets = "descriptionFacets"
            case avatarImageURL = "avatar"
            case likeCount
            case canAcceptInteractions = "acceptsInteractions"
            case labels
            case viewer
            case contentMode
            case indexedAt
        }

        /// The content mode for the feed generator.
        public enum ContentMode: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

            /// Declares the feed generator supports any post type.
            case unspecified

            /// Declares the feed generator returns posts with embeds from `app.bsky.embed.video`.
            case video

            /// An unknown value that the object may contain.
            case unknownValue(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .unspecified:
                        return "app.bsky.feed.defs#contentModeUnspecified"
                    case .video:
                        return "app.bsky.feed.defs#contentModeVideo"
                    case .unknownValue(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "app.bsky.feed.defs#contentModeUnspecified":
                        self = .unspecified
                    case "app.bsky.feed.defs#contentModeVideo":
                        self = .video
                    default:
                        self = .unknownValue(rawValue)
                }
            }
        }
    }

    /// A definition model for the viewer's state of the feed generator.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct GeneratorViewerStateDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of the viewer's like, if they liked the feed generator. Optional.
        public let likeURI: String?

        enum CodingKeys: String, CodingKey {
            case likeURI = "like"
        }
    }

    /// A definition model for a feed's skeleton.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct SkeletonFeedPostDefinition: Sendable, Codable {

        /// The URI of the post in the feed generator.
        ///
        /// - Note: This refers to the original post's URI. If the post is a repost, then `reason`
        /// will contain a value.
        public let postURI: String

        /// The indication that the post was a repost. Optional.
        public let reason: SkeletonReasonRepostUnion?

        /// The feed generator's context. Optional
        ///
        /// - Important: Current maximum length is 2,000 characters (these are raw characters).
        ///
        /// - Note: According to the AT Protocol specifications: "Context provided by
        /// feed generator that may be passed back alongside interactions."
        public let feedContext: String?

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.postURI, forKey: .postURI)
            try container.encodeIfPresent(self.reason, forKey: .reason)
            try container.truncatedEncodeIfPresent(self.feedContext, forKey: .feedContext, upToByteLength: 2_000)
        }

        enum CodingKeys: String, CodingKey {
            case postURI = "post"
            case reason
            case feedContext
        }

        // Unions
        /// The indication that the post was a repost.
        public enum SkeletonReasonRepostUnion: ATUnionProtocol {

            /// A very stripped down version of a repost.
            case skeletonReasonRepost(AppBskyLexicon.Feed.SkeletonReasonRepostDefinition)

            /// A pin in a feed generator.
            case skeletonReasonPin(AppBskyLexicon.Feed.SkeletonReasonPinDefinition)

            /// An unknown case.
            case unknown(String, [String: CodableValue])

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)
                let type = try container.decodeIfPresent(String.self, forKey: .type)

                switch type {
                    case "app.bsky.feed.defs#skeletonReasonRepost":
                        self = .skeletonReasonRepost(try AppBskyLexicon.Feed.SkeletonReasonRepostDefinition(from: decoder))
                    case "app.bsky.feed.defs#skeletonReasonPin":
                        self = .skeletonReasonPin(try AppBskyLexicon.Feed.SkeletonReasonPinDefinition(from: decoder))
                    default:
                        let singleValueDecodingContainer = try decoder.singleValueContainer()
                        let dictionary = try Self.decodeDictionary(from: singleValueDecodingContainer, decoder: decoder)

                        self = .unknown(type ?? "unknown", dictionary)
                }
            }

            public func encode(to encoder: any Encoder) throws {
                switch self {
                    case .skeletonReasonRepost(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#skeletonReasonRepost", forKey: .type)
                        try value.encode(to: encoder)
                    case .skeletonReasonPin(let value):
                        var container = encoder.container(keyedBy: CodingKeys.self)
                        try container.encode("app.bsky.feed.defs#skeletonReasonPin", forKey: .type)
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

    /// A definition model for a repost in a feed generator.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct SkeletonReasonRepostDefinition: Sendable, Codable {

        /// The URI of the repost.
        ///
        /// This property uniquely identifies the repost itself, separate from the original post's URI.
        public let uri: String

        enum CodingKeys: String, CodingKey {
            case uri = "repost"
        }
    }

    /// A definition model for a pin in a feed generator.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct SkeletonReasonPinDefinition: Sendable, Codable {}

    /// A definition model for a feed threadgate view.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct ThreadgateViewDefinition: Sendable, Codable, Equatable, Hashable {

        /// The URI of the feed's threadgate. Optional.
        public let threadgateURI: String?

        /// The CID hash of the feed's threadgate. Optional.
        public let cid: String?

        /// The record of the feed's threadgate. Optional.
        public let record: UnknownType?

        // TODO: Make sure this is correct.
        /// An array of user lists. Optional.
        public let lists: [AppBskyLexicon.Graph.ListViewBasicDefinition]?

        enum CodingKeys: String, CodingKey {
            case threadgateURI = "uri"
            case cid
            case record = "record"
            case lists = "lists"
        }
    }

    /// A definition model for an interaction for an item in a feed generator.
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
    public struct InteractionDefinition: Sendable, Codable {

        /// The URI of the item itself. Optional.
        public let itemURI: String?

        /// The interaction event of the feed generator. Optional.
        public let event: Event?

        /// The view in which the interaction occurred. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The view in which the interaction
        /// occurred."
        public let viewContext: ViewContext?

        /// Additional data for the interaction. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Additional data for the
        /// interaction, with an application-defined structure."
        public let payload: UnknownType?

        /// An interaction identifier that may be given upon an interaction.
        ///
        /// - Note: According to the AT Protocol specifications: "Unique identifier per request that may be
        /// passed back alongside interactions."
        public let requestID: String?

        /// The feed generator's context. Optional.
        ///
        /// - Important: Current maximum length is 2,000 characters (these are raw characters).
        ///
        /// - Note: According to the AT Protocol specifications: "Context on a feed item that was
        /// originally supplied by the feed generator on getFeedSkeleton."
        public let feedContext: String?

        public init(itemURI: String?, event: Event?, requestID: String?, feedContext: String?, viewContext: ViewContext? = nil,
                    payload: UnknownType? = nil) {
            self.itemURI = itemURI
            self.event = event
            self.viewContext = viewContext
            self.payload = payload
            self.requestID = requestID
            self.feedContext = feedContext
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.itemURI = try container.decodeIfPresent(String.self, forKey: .itemURI)
            self.event = try container.decodeIfPresent(AppBskyLexicon.Feed.InteractionDefinition.Event.self, forKey: .event)
            self.viewContext = try container.decodeIfPresent(AppBskyLexicon.Feed.InteractionDefinition.ViewContext.self, forKey: .viewContext)
            self.payload = try container.decodeIfPresent(UnknownType.self, forKey: .payload)
            self.feedContext = try container.decodeIfPresent(String.self, forKey: .feedContext)
            self.requestID = try container.decodeIfPresent(String.self, forKey: .requestID)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeIfPresent(self.itemURI, forKey: .itemURI)
            try container.encodeIfPresent(self.event, forKey: .event)
            try container.encodeIfPresent(self.viewContext, forKey: .viewContext)
            try container.encodeIfPresent(self.payload, forKey: .payload)
            try container.truncatedEncodeIfPresent(self.feedContext, forKey: .feedContext, upToByteLength: 2_000)
            try container.truncatedEncodeIfPresent(self.requestID, forKey: .requestID, upToByteLength: 100)
        }

        enum CodingKeys: String, CodingKey {
            case itemURI = "item"
            case event
            case viewContext
            case payload
            case feedContext
            case requestID = "reqId"
        }

        // Enums
        /// A definition model for an interaction event.
        ///
        /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
        public enum Event: String, Sendable, Codable {

            /// Indicates the feed generator should request less content similar to the feed's item.
            ///
            /// - Note: According to the AT Protocol specifications: "Request that less content like the
            /// given feed item be shown in the feed."
            case requestLess = "app.bsky.feed.defs#requestLess"

            /// Indicates the feed generator should request more content similar to the feed's item.
            ///
            /// - Note: According to the AT Protocol specifications: "Request that more content like the
            /// given feed item be shown in the feed."
            case requestMore = "app.bsky.feed.defs#requestMore"

            /// Indicates the feed generator clicked on the feed's item.
            ///
            /// - Note: According to the AT Protocol specifications: "User clicked through to the
            /// feed item."
            case clickthroughItem = "app.bsky.feed.defs#clickthroughItem"

            /// Indicates the user clicked on the author of the feed's item.
            ///
            /// - Note: According to the AT Protocol specifications: "User clicked through to the author
            /// of the feed item."
            case clickthroughAuthor = "app.bsky.feed.defs#clickthroughAuthor"

            /// Indicates the user clicked on the reposter of the feed's item.
            ///
            /// - Note: According to the AT Protocol specifications: "User clicked through to the reposter
            /// of the feed item."
            case clickthroughReposter = "app.bsky.feed.defs#clickthroughReposter"

            /// Indicates the user clicked on the embedded content of the feed's item.
            ///
            /// - Note: According to the AT Protocol specifications: "User clicked through to the embedded
            /// content of the feed item."
            case clickthroughEmbed = "app.bsky.feed.defs#clickthroughEmbed"

            /// Declares the feed generator supports any post type.
            ///
            /// - Note: According to the AT Protocol specifications: "Declares the feed generator
            /// returns any types of posts."
            case contentModeUnspecified = "app.bsky.feed.defs#contentModeUnspecified"

            /// Declares the feed generator returns posts with embeds from `app.bsky.embed.video`.
            ///
            /// - Note: According to the AT Protocol specifications: "Declares the feed generator
            /// returns posts containing app.bsky.embed.video embeds."
            case contentModeVideo = "app.bsky.feed.defs#contentModeVideo"

            /// Indicates the user has viewed the item in the feed.
            ///
            /// - Note: According to the AT Protocol specifications: "Feed item was seen by user."
            case interactionSeen = "app.bsky.feed.defs#interactionSeen"

            /// Indicates the user has liked the item of the feed.
            ///
            /// - Note: According to the AT Protocol specifications: "User liked the feed item."
            case interactionLike = "app.bsky.feed.defs#interactionLike"

            /// Indicates the user has reposted the item of the feed.
            ///
            /// - Note: According to the AT Protocol specifications: "User reposted the feed item."
            case interactionRepost = "app.bsky.feed.defs#interactionRepost"

            /// Indicates the user has replied to the item of the feed.
            ///
            /// - Note: According to the AT Protocol specifications: "User replied to the feed item."
            case interactionReply = "app.bsky.feed.defs#interactionReply"

            /// Indicates the user has quote posted the feed's item.
            ///
            /// - Note: According to the AT Protocol specifications: "User quoted the feed item."
            case interactionQuote = "app.bsky.feed.defs#interactionQuote"

            /// Indicates the user has shared the feed's item.
            ///
            /// - Note: According to the AT Protocol specifications: "User shared the feed item."
            case interactionShare = "app.bsky.feed.defs#interactionShare"

            /// Indicates the user has followed the author of the feed's item.
            ///
            /// - Note: According to the AT Protocol specifications: "User followed the author of the
            /// feed item."
            case interactionFollow = "app.bsky.feed.defs#interactionFollow"

            /// Indicates an application-defined interaction with the feed's item.
            ///
            /// - Note: According to the AT Protocol specifications: "Application-defined interaction
            /// with the feed item."
            case interactionUnspecced = "app.bsky.feed.defs#interactionUnspecced"
        }

        /// The view in which the interaction occurred.
        ///
        /// - Note: According to the AT Protocol specifications: "The view in which the interaction
        /// occurred."
        ///
        /// - SeeAlso: This is based on the [`app.bsky.feed.defs`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/defs.json
        public enum ViewContext: Sendable, Codable, Equatable, Hashable, ATLexiconKnownValue {

            /// Indicates the interaction occurred in a feed.
            case feed

            /// Indicates the interaction occurred in a thread.
            case thread

            /// An unknown value that the object may contain.
            case unknownValue(String)

            /// Provides the raw string value for encoding, decoding, and comparison.
            public var rawValue: String {
                switch self {
                    case .feed:
                        return "feed"
                    case .thread:
                        return "thread"
                    case .unknownValue(let value):
                        return value
                }
            }

            public init(rawValue: String) {
                switch rawValue {
                    case "feed":
                        self = .feed
                    case "thread":
                        self = .thread
                    default:
                        self = .unknownValue(rawValue)
                }
            }
        }
    }
}
