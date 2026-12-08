//
//  ComAtprotoSpaceGetSpaceMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Gets a space and its policy.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a space and its policy. Requires
    /// auth as the space authority, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.getSpace`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/getSpace.json
    ///
    /// - Parameter space: The reference of the space.
    /// - Returns: The reference and policy of the space.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getSpace(
        space: String
    ) async throws -> ComAtprotoLexicon.Space.GetSpaceOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.getSpace") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("space", space))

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
                decodeTo: ComAtprotoLexicon.Space.GetSpaceOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
