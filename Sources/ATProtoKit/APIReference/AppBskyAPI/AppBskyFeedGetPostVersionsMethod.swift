//
//  AppBskyFeedGetPostVersionsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-15.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Gets the version history of a post.
    ///
    /// - Note: According to the AT Protocol specifications: "Get the version history of a post.
    /// Only versions the AppView accepted as valid edits are included."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.feed.getPostVersions`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/feed/getPostVersions.json
    ///
    /// - Parameter postURI: The URI of the post.
    /// - Returns: The URI of the post and an array of versions of the post, newest first.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getPostVersions(
        for postURI: String
    ) async throws -> AppBskyLexicon.Feed.GetPostVersionsOutput {
        let session = try await self.getUserSession()
        let requiresAuthorization = session != nil

        let sessionURL = session?.serviceEndpoint.absoluteString ?? self.pdsURL
        guard let requestURL = URL(string: sessionURL)?
            .appendingURLPathComponent("xrpc")
            .appendingURLPathComponent("app.bsky.feed.getPostVersions") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("uri", postURI))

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
                decodeTo: AppBskyLexicon.Feed.GetPostVersionsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
