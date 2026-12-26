//
//  AppBskyGraphSearchStarterPacksV2Method.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-13.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Retrieves the results of a v2 search query for starter packs.
    ///
    /// - Note: According to the AT Protocol specifications: "Find starter packs matching
    /// search criteria. Does not require auth."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.graph.searchStarterPacksV2`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/app/bsky/graph/searchStarterPacksV2.json
    ///
    /// - Parameters:
    ///   - query: The string being searched against. Lucene query syntax recommended.
    ///   - limit: The number of starter packs to return. Optional. Defaults to `25`.
    ///   Can only choose between `1` and `100`.
    ///   - cursor: The mark used to indicate the starting point for the next set
    ///   of results. Optional.
    /// - Returns: An array of starter packs, the estimated total number of matching hits, and an
    /// optional cursor to expand the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func searchStarterPacksV2(
        matching query: String,
        limit: Int? = 25,
        cursor: String? = nil
    ) async throws -> AppBskyLexicon.Graph.SearchStarterPacksV2Output {
        let session = try await self.getUserSession()
        let requiresAuthorization = session != nil

        let sessionURL = session?.serviceEndpoint.absoluteString ?? self.pdsURL
        guard let requestURL = URL(string: sessionURL)?
            .appendingURLPathComponent("xrpc")
            .appendingURLPathComponent("app.bsky.graph.searchStarterPacksV2") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("q", query))

        if let limit {
            let finalLimit = max(1, min(limit, 100))
            queryItems.append(("limit", "\(finalLimit)"))
        }

        if let cursor {
            queryItems.append(("cursor", cursor))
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
                requiresAuthorization: requiresAuthorization
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: AppBskyLexicon.Graph.SearchStarterPacksV2Output.self
            )

            return response
        } catch {
            throw error
        }
    }
}
