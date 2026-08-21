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
        ATRecordDecoder(type: AppBskyLexicon.Graph.StarterpackRecord.self),
        ATRecordDecoder(type: AppBskyLexicon.Labeler.ServiceRecord.self),
        ATRecordDecoder(type: ChatBskyLexicon.Actor.DeclarationRecord.self)
    ]
}

/// A structure to configure JSON decoders for polymorphic record decoding.
///
/// ``UnknownType`` reads a record's `$type` value and uses the registry snapshot attached to its
/// decoder to recover a concrete ``ATRecordProtocol`` value. A normal `JSONDecoder` does not have
/// this registry, so lexicon models should be decoded with a decoder created here.
public struct ATRecordJSONDecoderProvider: Sendable {

    /// Creates an empty instance of `ATRecordJSONDecoderProvider`.
    public init() {}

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
