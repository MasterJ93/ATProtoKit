//
//  ComAtprotoSpaceImportSpaceMetaMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Imports the state of a space from a STAR file.
    ///
    /// - Note: According to the AT Protocol specifications: "Import a space's state from an archive
    /// produced by exportSpaceMeta, for account migration. Must be called before importing the
    /// authority's space repo with importRepo. Requires auth as the space authority, implemented by
    /// PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.importSpaceMeta`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/importSpaceMeta.json
    ///
    /// - Parameter spaceMetadata: The state of the space in the form of a STAR file.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func importSpaceMetadata(
        _ spaceMetadata: Data
    ) async throws {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.importSpaceMeta") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        do {
            var request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .post,
                acceptValue: nil,
                contentTypeValue: "application/vnd.dasl.star",
                requiresAuthorization: true
            )
            request.httpBody = spaceMetadata

            _ = try await apiClientService.sendRequest(request)
        } catch {
            throw error
        }
    }
}
