//
//  AppBskyFeedGetListFeedMethod.swift
//
//
//  Created by Christopher Jr Riley on 2024-03-06.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Retireves recent posts and reposts from a given list feed.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a feed of recent posts from a
    /// list (posts and reposts from any actors on the list). Does not require auth."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.getListFeed`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/getListFeed.json
    ///
    /// - Parameters:
    ///   - uri: The URI of a list.
    ///   - limit: The number of suggested users to follow. Optional. Defaults to `50`.
    ///   Can only choose between `1` and `100`.
    ///   - cursor: The mark used to indicate the starting point for the next set
    ///   of results. Optional.
    ///   - since: Return only items newer than the position identified by this cursor value,
    ///   newest first. Use the startCursor from a previous response. The item at that position
    ///   is not returned because the caller already holds it. When the bounded range is exhausted,
    ///   the returned cursor equals this value so that pagination continues below the boundary.
    ///   - accessToken: The access token of the user. Optional.
    ///   - labelersValue: The `atproto-accept-labelers` header value, containing the labeler
    ///   services whose labels should be applied to the response. Optional.
    /// - Returns: An array of posts in a feed, with an optional cursor to extend the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getListFeed(
        from uri: String,
        limit: Int? = 50,
        cursor: String? = nil,
        since: String? = nil,
        accessToken: String? = nil,
        labelersValue: String? = nil
    ) async throws -> AppBskyLexicon.Feed.GetListFeedOutput {
        let session = try await self.getUserSession()
        let requiresAuthorization = session != nil

        let sessionURL = session?.serviceEndpoint.absoluteString ?? self.pdsURL
        guard let requestURL = URL(string: sessionURL)?
            .appendingURLPathComponent("xrpc")
            .appendingURLPathComponent("app.bsky.feed.getListFeed") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("list", uri))

        if let limit {
            let finalLimit = max(1, min(limit, 100))
            queryItems.append(("limit", "\(finalLimit)"))
        }

        if let cursor {
            queryItems.append(("cursor", cursor))
        }
        
        if let since {
            queryItems.append(("since", since))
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
                requiresAuthorization: requiresAuthorization,
                labelersValue: labelersValue
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: AppBskyLexicon.Feed.GetListFeedOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
