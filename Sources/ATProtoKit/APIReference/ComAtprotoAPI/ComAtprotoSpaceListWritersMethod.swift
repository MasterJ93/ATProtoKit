//
//  ComAtprotoSpaceListWritersMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Lists the repositories in a space's writer set.
    ///
    /// - Important: The space host only accepts a space credential for this method, which
    /// ATProtoKit doesn't support yet.
    ///
    /// - Note: According to the AT Protocol specifications: "List the repos in a space's writer
    /// set, with the latest known state of each: its current revision, or its removal from the
    /// writer set. Requires a space credential, implemented by the space host."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listWriters`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listWriters.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - limit: The number of items that can be in the list. Optional. Defaults to `100`. Can
    ///   only choose between `1` and `1000`.
    ///   - cursor: The mark used to indicate the starting point for the next set of results.
    ///   Optional.
    /// - Returns: An array of the latest updates to each repository, with an optional cursor to
    /// extend the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func listWriters(
        space: String,
        limit: Int? = 100,
        cursor: String? = nil
    ) async throws -> ComAtprotoLexicon.Space.ListWritersOutput {
        guard space.hasPrefix("at:space/"),
              let spaceDID = space.dropFirst("at:space/".count).split(separator: "/").first else {
            throw ATRequestPrepareError.invalidFormat
        }

        let host = try await self.atidentityResolver.resolvePDSEndpoint(from: String(spaceDID))

        guard let requestURL = URL(string: "\(host)/xrpc/com.atproto.space.listWriters") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("space", space))

        if let limit {
            let finalLimit = max(1, min(limit, 1000))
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
                authorizationValue: nil
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ComAtprotoLexicon.Space.ListWritersOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
