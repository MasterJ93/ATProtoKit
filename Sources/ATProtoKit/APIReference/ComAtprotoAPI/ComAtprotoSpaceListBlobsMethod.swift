//
//  ComAtprotoSpaceListBlobsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Lists the blob CIDs referenced by records in a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "List blob CIDs referenced by records
    /// in a space repo. Requires auth as the repo's account or with a space credential; implemented
    /// by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listBlobs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listBlobs.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the repository.
    ///   - limit: The number of items that can be in the list. Optional. Defaults to `500`. Can
    ///   only choose between `1` and `1000`.
    ///   - cursor: The mark used to indicate the starting point for the next set of results.
    ///   Optional.
    /// - Returns: An array of blob CIDs, with an optional cursor to extend the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func listSpaceBlobs(
        space: String,
        repositoryDID: String,
        limit: Int? = 500,
        cursor: String? = nil
    ) async throws -> ComAtprotoLexicon.Space.ListBlobsOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.listBlobs") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("space", space))

        queryItems.append(("repo", repositoryDID))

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
                decodeTo: ComAtprotoLexicon.Space.ListBlobsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
