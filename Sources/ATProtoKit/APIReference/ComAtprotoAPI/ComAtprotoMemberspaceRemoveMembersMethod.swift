//
//  ComAtprotoMemberspaceRemoveMembersMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Removes members from a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Remove members from a space in a
    /// single commit. DIDs that are not members are ignored. Requires auth as the space authority,
    /// implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.memberspace.removeMembers`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/memberspace/removeMembers.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - dids: An array of decentralized identifiers (DIDs) of the members to remove.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func removeMembers(
        space: String,
        dids: [String]
    ) async throws {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.memberspace.removeMembers") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.MemberSpace.RemoveMembersRequestBody(
            space: space,
            dids: dids
        )

        do {
            let request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .post,
                acceptValue: "application/json",
                contentTypeValue: "application/json",
                requiresAuthorization: true
            )

            _ = try await apiClientService.sendRequest(
                request,
                withEncodingBody: requestBody
            )
        } catch {
            throw error
        }
    }
}
