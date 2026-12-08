//
//  ComAtprotoSpaceGetRecordMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Gets a record from a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a single record from a space repo.
    /// Responses are authenticated with a MAC. Requires auth as the repo's account or with a space
    /// credential; implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.getRecord`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/getRecord.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the repository.
    ///   - collection: The Namespaced Identifier (NSID) of the record collection.
    ///   - recordKey: The record key of the record.
    /// - Returns: The URI, CID, and value of the record.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getSpaceRecord(
        space: String,
        repositoryDID: String,
        collection: String,
        recordKey: String
    ) async throws -> ComAtprotoLexicon.Space.GetRecordOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.getRecord") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("space", space))

        queryItems.append(("repo", repositoryDID))

        queryItems.append(("collection", collection))

        queryItems.append(("rkey", recordKey))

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
                decodeTo: ComAtprotoLexicon.Space.GetRecordOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
