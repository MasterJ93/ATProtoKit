//
//  ComAtprotoSpaceUpdateSpaceMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Replaces the policy of a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Replace the policy of a space.
    /// Changing to a different policy type discards state held by the previous policy, such as a
    /// member list. Requires auth as the space authority, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.updateSpace`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/updateSpace.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - policy: The new policy of the space.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func updateSpace(
        space: String,
        policy: ComAtprotoLexicon.Space.PolicyUnion
    ) async throws {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.updateSpace") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.Space.UpdateSpaceRequestBody(
            space: space,
            policy: policy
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
