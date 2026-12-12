//
//  ComAtprotoSpaceExportSpaceMetaMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Exports the state of a space as a STAR file.
    ///
    /// - Note: According to the AT Protocol specifications: "Export a space's state, such as its
    /// policy and member list, as a STAR file for account migration. Requires auth as the space
    /// authority, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.exportSpaceMeta`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/exportSpaceMeta.json
    ///
    /// - Parameter space: The reference of the space.
    /// - Returns: A STAR file, containing the state of the space.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func exportSpaceMetadata(
        space: String
    ) async throws -> Data {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.exportSpaceMeta") else {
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
