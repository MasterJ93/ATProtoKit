//
//  ATRecordJSONDecoderProvider.swift
//
//
//  Created by Christopher Jr Riley on 2026-08-20.
//

import Foundation

/// Provides the built-in record decoders used for Bluesky records.
public struct BlueskyRecordDecoderCatalog: Sendable {

    /// Creates an empty instance of `BlueskyRecordDecoderCatalog`.
    public init() {}

    /// The record decoders for the Bluesky record types supported by ATProtoKit.
    public var recordDecoders: [ATRecordDecoder] {
        return Self.blueskyRecordDecoders
    }

    /// An array of record decoders.
    private static let blueskyRecordDecoders: [ATRecordDecoder] = [
        ATRecordDecoder(type: AppBskyLexicon.Actor.ContentVisibilityDeclarationRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Actor.LinkRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Actor.ProfileRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Actor.StatusRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Feed.GeneratorRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Feed.LikeRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Feed.PostRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Feed.PostgateRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Feed.RepostRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Feed.ThreadgateRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Graph.BlockRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Graph.FollowRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Graph.ListRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Graph.ListBlockRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Graph.ListItemRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Graph.ReferenceListOptOutRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Graph.StarterpackRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Graph.VerificationRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Labeler.ServiceRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Notification.DeclarationRecord.self),
        ATRecordDecoder(type: ChatBskyLexicon.Actor.DeclarationRecord.self)
    ]
}

/// A structure to configure JSON decoders for polymorphic record decoding.
///
/// ``UnknownType`` reads a record's `$type` value and uses the registry snapshot attached to its
/// decoder to recover a concrete ``ATRecordProtocol`` value. A normal `JSONDecoder` does not have
/// this registry, so lexicon models should be decoded with a decoder created here.
///
/// `ATRecordJSONDecoderProvider` comes with a built-in method specifically for adding Bluesky record
/// lexicon models, on top of your own record lexicon models. If you need to use only some of the Bluesky
/// records, you can create your own array of `ATRecordDecoder` and manually add them.
///
/// ```swift
/// let records = [
///     ATRecordDecoder(type: AppBskyLexicon.Feed.PostRecord.self),
///     ATRecordDecoder(type: AppBskyLexicon.Feed.PostgateRecord.self),
///     ATRecordDecoder(type: AppBskyLexicon.Feed.LikeRecord.self),
///     ATRecordDecoder(type: AppBskyLexicon.Feed.RepostRecord.self)
/// ]
///
/// var recordRegistry: [String: ATRecordDecoder] = [:]
/// for recordDecoder in recordDecoders where recordRegistry[recordDecoder.typeIdentifier] == nil {
///     recordRegistry[recordDecoder.typeIdentifier] = recordDecoder
/// }
///
/// let jsonDecoderProvider = ATRecordJSONDecoderProvider()
/// let jsonDecoder = jsonDecoderProvider.createDecoder(recordRegistry: recordRegistry)
/// ```
///
/// - Important: Make sure there are no duplicates in the dictionary. You can ensure this by using the
/// `for... in... while` loop shown in the example above.
public struct ATRecordJSONDecoderProvider: Sendable {

    /// Creates an empty instance of `ATRecordJSONDecoderProvider`.
    public init() {}

    /// Creates a decoder configured with the built-in Bluesky record decoders.
    ///
    /// This is effectively the same thing as ``createDecoder(recordRegistry:)``, except that the Bluesky
    /// record decoders are implemented on top of the other decoders. Additional decoders are added only
    /// when their Namespaced Identifier (NSID) is not already present.
    ///
    /// - Parameter additionalRecordDecoders: Additional concrete record decoders to register.
    /// Defaults to `[]`.
    /// - Returns: A `JSONDecoder` configured to decode built-in and additional AT Protocol records.
    public func createBlueskyDecoder(additionalRecordDecoders: [ATRecordDecoder] = []) -> JSONDecoder {
        let builtInRecordDecoders = BlueskyRecordDecoderCatalog().recordDecoders
        let recordDecoders = builtInRecordDecoders + additionalRecordDecoders
        var recordRegistry: [String: ATRecordDecoder] = [:]

        // If the record lexicon model already exists, then skip the model and move on to the next one.
        for recordDecoder in recordDecoders where recordRegistry[recordDecoder.typeIdentifier] == nil {
            recordRegistry[recordDecoder.typeIdentifier] = recordDecoder
        }

        return self.createDecoder(recordRegistry: recordRegistry)
    }

    /// Creates a decoder configured with an existing record registry snapshot.
    ///
    /// - Parameter recordRegistry: Record decoders keyed by their Namespaced Identifiers (NSIDs).
    /// - Returns: A `JSONDecoder`, configured to decode the records in `recordRegistry`.
    public func createDecoder(recordRegistry: [String: ATRecordDecoder]) -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.useRecordRegistrySnapshot(recordRegistry)

        return decoder
    }
}
