//
//  AppBskyEmbedGetEmbedExternalViewMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-08-10.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Resolves an AT-URI record into the data needed to render an enhanced external embed.
    ///
    /// - Note: According to the AT Protocol specifications: "Resolve one AT-URI record into the
    /// data needed to render an enhanced external embed. The records are validated against the
    /// requested `url` before any view is built. When validation passes, returns `data`,
    /// `associatedRefs` (strongRefs to embed into a post's external.associatedRefs) and the raw
    /// `associatedRecords`, plus a legacy `view` for Standard.site records only. When validation
    /// fails, only `unverifiedAssociatedRefs` and `unverifiedAssociatedRecords` are returned and no
    /// view or data is built. The response is empty (`{}`) when no record URI was usable or the
    /// record could not be resolved; clients should fall back to their own link-card rendering in
    /// that case and skip writing strongRefs to the post."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.embed.getEmbedExternalView`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/embed/getEmbedExternalView.json
    ///
    /// - Parameters:
    ///   - url: The canonical web URL the embed represents. Used as the returned view's `uri`.
    ///   - canonicalURI: The canonical AT URI of the atproto record found on the webpage. When
    ///   provided, takes precedence over `uris`. Optional. Defaults to `nil`.
    ///   - uris: The legacy AT-URIs for Standard.site callers, ignored when `canonicalURI` is
    ///   provided. Current maximum is 4 items. Optional. Defaults to `nil`.
    /// - Returns: The hydrated embed data, a legacy view, associated strong references, and raw
    /// record data.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getEmbedExternalView(
        url: String,
        canonicalURI: String? = nil,
        uris: [String]? = nil
    ) async throws -> AppBskyLexicon.Embed.GetEmbedExternalViewOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/app.bsky.embed.getEmbedExternalView") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("url", url))

        if let canonicalURI {
            queryItems.append(("canonicalUri", canonicalURI))
        }

        if let uris {
            let cappedURIs = uris.prefix(4)
            queryItems += cappedURIs.map { ("uris", $0) }
        }

        let queryURL: URL

        do {
            queryURL = try apiClientService.setQueryItems(
                for: requestURL,
                with: queryItems
            )

            let request = apiClientService.createRequest(
                forRequest: queryURL,
                andMethod: .get,
                acceptValue: "application/json",
                contentTypeValue: nil,
                requiresAuthorization: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: AppBskyLexicon.Embed.GetEmbedExternalViewOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
