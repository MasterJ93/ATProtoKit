//
//  ComAtprotoSpaceListSpacesMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Lists the spaces that the user account has written to or is the authority for.
    ///
    /// - Note: According to the AT Protocol specifications: "List spaces that the authenticated
    /// account has written to or is the authority for. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listSpaces`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listSpaces.json
    ///
    /// - Parameters:
    ///   - spaceDID: The decentralized identifier (DID) of the space authority to filter by.
    ///   Optional.
    ///   - spaceType: The Namespaced Identifier (NSID) of the space type to filter by. Optional.
    ///   - limit: The number of items that can be in the list. Optional. Defaults to `50`. Can only
    ///   choose between `1` and `100`.
    ///   - cursor: The mark used to indicate the starting point for the next set of results.
    ///   Optional.
    /// - Returns: An array of spaces, with an optional cursor to extend the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func listSpaces(
        spaceDID: String? = nil,
        spaceType: String? = nil,
        limit: Int? = 50,
        cursor: String? = nil
    ) async throws -> ComAtprotoLexicon.Space.ListSpacesOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.listSpaces") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        if let spaceDID {
            queryItems.append(("spaceDid", spaceDID))
        }

        if let spaceType {
            queryItems.append(("spaceType", spaceType))
        }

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
                requiresAuthorization: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ComAtprotoLexicon.Space.ListSpacesOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
