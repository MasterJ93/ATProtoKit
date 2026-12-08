//
//  ComAtprotoMemberspaceListMembersMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Lists the members of a space.
    ///
    /// - Note: According to the AT Protocol specifications: "List the members of a space with a
    /// memberspace policy. Requires auth as the space authority, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.memberspace.listMembers`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/memberspace/listMembers.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - limit: The number of items that can be in the list. Optional. Defaults to `100`. Can
    ///   only choose between `1` and `1000`.
    ///   - cursor: The mark used to indicate the starting point for the next set of results.
    ///   Optional.
    /// - Returns: An array of members, with an optional cursor to extend the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func listMembers(
        space: String,
        limit: Int? = 100,
        cursor: String? = nil
    ) async throws -> ComAtprotoLexicon.MemberSpace.ListMembersOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.memberspace.listMembers") else {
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
                requiresAuthorization: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ComAtprotoLexicon.MemberSpace.ListMembersOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
