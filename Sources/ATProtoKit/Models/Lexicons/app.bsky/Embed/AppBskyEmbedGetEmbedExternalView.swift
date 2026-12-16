//
//  AppBskyEmbedGetEmbedExternalView.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-08-10.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension AppBskyLexicon.Embed {

    /// An output model for resolving an AT-URI record into the data needed to render an enhanced
    /// external embed.
    ///
    /// - Note: According to the AT Protocol specifications: "Resolve one AT-URI record into the
    /// data needed to render an enhanced external embed."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.embed.getEmbedExternalView`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/embed/getEmbedExternalView.json
    public struct GetEmbedExternalViewOutput: Sendable, Codable {

        /// The legacy hydrated view of the embed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Legacy hydrated view of the embed,
        /// returned for Standard.site records only. Present only when validation passed and the
        /// records supply enough information to populate the required `viewExternal` fields."
        public let view: AppBskyLexicon.Embed.ExternalDefinition.View?

        /// The hydrated data of the embed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Preferred to #view. Hydrated data of
        /// the embed. Present only when validation passed and the records supply enough information
        /// to populate the required fields."
        public let data: AppBskyLexicon.Embed.ExternalDefinition.View.DataUnion?

        /// Strong references to the Atmosphere records selected for persistence in a post. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "StrongRefs (URI+CID) of the
        /// Atmosphere records selected for persistence in a post, suitable for embedding into its
        /// external.associatedRefs: the canonical record, plus only the additional records the
        /// service chooses to persist for its collection. This can be a subset of the records used
        /// to render `data`, which may also draw on other hydrated records such as recommendations,
        /// subscriptions, or favorites. Present only when validation passed. Index-aligned with
        /// `associatedRecords`."
        public let associatedRefs: [ComAtprotoLexicon.Repository.StrongReference]?

        /// The raw record data of the Atmosphere records selected for persistence. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The raw record data of the
        /// Atmosphere records selected for persistence, index-aligned with `associatedRefs`.
        /// Returned for convenience, to avoid the client separately fetching them. Present only
        /// when validation passed."
        public let associatedRecords: [UnknownType]?

        /// Strong references to the Atmosphere records selected for persistence when validation
        /// of the requested URL failed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "StrongRefs (URI+CID) of the same
        /// persistence-selected Atmosphere records (the canonical record plus chosen additional
        /// records) when validation of the requested `url` failed. These must not be written to a
        /// post. Index-aligned with `unverifiedAssociatedRecords`."
        ///
        /// - Warning: These references must not be written to a post.
        public let unverifiedAssociatedRefs: [ComAtprotoLexicon.Repository.StrongReference]?

        /// The raw record data of the Atmosphere records selected for persistence when validation
        /// of the requested URL failed. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "The raw record data of the
        /// persistence-selected Atmosphere records, index-aligned with `unverifiedAssociatedRefs`.
        /// Present only when validation failed."
        public let unverifiedAssociatedRecords: [UnknownType]?
    }
}
