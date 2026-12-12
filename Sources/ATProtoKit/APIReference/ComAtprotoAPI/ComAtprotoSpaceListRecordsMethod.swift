//
//  ComAtprotoSpaceListRecordsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Lists records in a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "List records in a space repo,
    /// optionally filtered by collection. Requires auth as the repo's account or with a space
    /// credential; implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listRecords`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listRecords.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the repository.
    ///   - collection: The Namespaced Identifier (NSID) of the record collection. Optional.
    ///   - limit: The number of items that can be in the list. Optional. Defaults to `50`. Can only
    ///   choose between `1` and `1000`.
    ///   - cursor: The mark used to indicate the starting point for the next set of results.
    ///   Optional.
    ///   - shouldExcludeValues: Indicates whether the values of the records should be excluded.
    ///   Optional.
    /// - Returns: An array of records, with an optional cursor to extend the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func listSpaceRecords(
        space: String,
        repositoryDID: String,
        collection: String? = nil,
        limit: Int? = 50,
        cursor: String? = nil,
        shouldExcludeValues: Bool? = nil
    ) async throws -> ComAtprotoLexicon.Space.ListRecordsOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.listRecords") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("space", space))

        queryItems.append(("repo", repositoryDID))

        if let collection {
            queryItems.append(("collection", collection))
        }

        if let limit {
            let finalLimit = max(1, min(limit, 1000))
            queryItems.append(("limit", "\(finalLimit)"))
        }

        if let cursor {
            queryItems.append(("cursor", cursor))
        }

        if let shouldExcludeValues {
            queryItems.append(("excludeValues", "\(shouldExcludeValues)"))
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
                decodeTo: ComAtprotoLexicon.Space.ListRecordsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
