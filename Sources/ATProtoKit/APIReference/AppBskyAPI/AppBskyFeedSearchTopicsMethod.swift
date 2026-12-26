//
//  AppBskyFeedSearchTopicsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-15.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Retrieves topic suggestions for a prefix search term.
    ///
    /// - Note: According to the AT Protocol specifications: "Find topic suggestions for a prefix
    /// search term. Expected use is for auto-completion during topic selection."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.searchTopics`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/searchTopics.json
    ///
    /// - Parameters:
    ///   - query: The prefix of the topic being searched. If omitted, returns active topics.
    ///   Optional. Defaults to `nil`.
    ///   - limit: The number of topics to return. Optional. Defaults to `10`.
    ///   Can only choose between `1` and `100`.
    /// - Returns: An array of topics.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func searchTopics(
        matching query: String? = nil,
        limit: Int? = 10
    ) async throws -> AppBskyLexicon.Feed.SearchTopicsOutput {
        let session = try await self.getUserSession()
        let requiresAuthorization = session != nil

        let sessionURL = session?.serviceEndpoint.absoluteString ?? self.pdsURL
        guard let requestURL = URL(string: sessionURL)?
            .appendingURLPathComponent("xrpc")
            .appendingURLPathComponent("app.bsky.feed.searchTopics") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        if let query {
            queryItems.append(("q", query))
        }

        if let limit {
            let finalLimit = max(1, min(limit, 100))
            queryItems.append(("limit", "\(finalLimit)"))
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
                decodeTo: AppBskyLexicon.Feed.SearchTopicsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
