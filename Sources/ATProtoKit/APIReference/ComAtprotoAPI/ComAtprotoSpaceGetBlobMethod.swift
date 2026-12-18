//
//  ComAtprotoSpaceGetBlobMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Gets a blob referenced by a record in a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a blob referenced by a record in a
    /// space repo. Returns the full blob as originally uploaded. Requires auth as the repo's
    /// account or with a space credential; implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.getBlob`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/getBlob.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the repository.
    ///   - cid: The CID of the blob.
    /// - Returns: The blob as originally uploaded.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getSpaceBlob(
        space: String,
        repositoryDID: String,
        cid: String
    ) async throws -> ATBlob<Data> {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.getBlob") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("space", space))

        queryItems.append(("repo", repositoryDID))

        queryItems.append(("cid", cid))

        let queryURL: URL

        do {
            queryURL = try apiClientService.setQueryItems(
                for: requestURL,
                with: queryItems
            )

            let request = apiClientService.createRequest(
                forRequest: queryURL,
                andMethod: .get,
                acceptValue: "*/*",
                contentTypeValue: nil,
                requiresAuthorization: true
            )
            let response = try await apiClientService.sendBlobRequest(
                request,
                cid: cid,
                as: Data.self
            )

            return response
        } catch {
            throw error
        }
    }
}
