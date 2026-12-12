//
//  ComAtprotoSpaceListRepoOpsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Lists the operations on a space repository after a given revision.
    ///
    /// - Note: According to the AT Protocol specifications: "List operations on a space repo after
    /// a given revision. Used for incremental sync. Hosts may truncate the log, so use getRepo for
    /// a full sync. Responses are authenticated with a MAC. Requires auth as the repo's account or
    /// with a space credential; implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listRepoOps`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listRepoOps.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the repository.
    ///   - sinceRevision: The revision of the repository to list operations after. Optional.
    ///   - limit: The number of items that can be in the list. Optional. Defaults to `100`. Can
    ///   only choose between `1` and `1000`.
    ///   - cursor: The mark used to indicate the starting point for the next set of results.
    ///   Optional.
    ///   - shouldExcludeValues: Indicates whether the values of the records should be excluded.
    ///   Optional.
    /// - Returns: An array of operations and the current commit, with an optional cursor to extend
    /// the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func listRepositoryOperations(
        space: String,
        repositoryDID: String,
        sinceRevision: String? = nil,
        limit: Int? = 100,
        cursor: String? = nil,
        shouldExcludeValues: Bool? = nil
    ) async throws -> ComAtprotoLexicon.Space.ListRepositoryOperationsOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.listRepoOps") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("space", space))

        queryItems.append(("repo", repositoryDID))

        if let sinceRevision {
            queryItems.append(("since", sinceRevision))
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
                decodeTo: ComAtprotoLexicon.Space.ListRepositoryOperationsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
