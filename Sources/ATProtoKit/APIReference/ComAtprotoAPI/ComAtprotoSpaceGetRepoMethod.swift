//
//  ComAtprotoSpaceGetRepoMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Downloads a space repository as a STAR file.
    ///
    /// - Note: According to the AT Protocol specifications: "Download a space repo as a STAR file.
    /// Responses are authenticated with a MAC. Requires auth as the repo's account or with a space
    /// credential; implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.getRepo`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/getRepo.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the repository.
    /// - Returns: A STAR file, containing the space repository.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getSpaceRepository(
        space: String,
        repositoryDID: String
    ) async throws -> Data {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.getRepo") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("space", space))

        queryItems.append(("repo", repositoryDID))

        let queryURL: URL

        do {
            queryURL = try apiClientService.setQueryItems(
                for: requestURL,
                with: queryItems
            )

            let request = apiClientService.createRequest(
                forRequest: queryURL,
                andMethod: .get,
                acceptValue: "application/vnd.dasl.star",
                contentTypeValue: nil,
                requiresAuthorization: true
            )
            let response = try await apiClientService.sendRequest(request)

            return response
        } catch {
            throw error
        }
    }
}
