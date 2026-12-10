//
//  ComAtprotoSpaceImportRepoMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Imports the user account's space repository from a STAR file.
    ///
    /// - Note: According to the AT Protocol specifications: "Import the authenticated account's
    /// space repo from a STAR file, for account migration. If the account is the space's authority,
    /// the space must first be imported with importSpaceMeta. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.importRepo`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/importRepo.json
    ///
    /// - Parameter repositoryData: The space repository data in the form of a STAR file.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func importSpaceRepository(
        _ repositoryData: Data
    ) async throws {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.importRepo") else {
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
            request.httpBody = repositoryData

            _ = try await apiClientService.sendRequest(request)
        } catch {
            throw error
        }
    }
}
