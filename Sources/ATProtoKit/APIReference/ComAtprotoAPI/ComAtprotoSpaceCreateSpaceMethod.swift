//
//  ComAtprotoSpaceCreateSpaceMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Creates a space, with the user account as its authority.
    ///
    /// - Note: According to the AT Protocol specifications: "Create a new space, with the
    /// authenticated account as its authority. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.createSpace`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/createSpace.json
    ///
    /// - Parameters:
    ///   - spaceType: The Namespaced Identifier (NSID) of the space type.
    ///   - spaceKey: The key of the space. Optional.
    ///   - policy: The policy of the space.
    /// - Returns: The reference of the space that was successfully created.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func createSpace(
        spaceType: String,
        spaceKey: String? = nil,
        policy: ComAtprotoLexicon.Space.PolicyUnion
    ) async throws -> ComAtprotoLexicon.Space.CreateSpaceOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.createSpace") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.Space.CreateSpaceRequestBody(
            spaceType: spaceType,
            spaceKey: spaceKey,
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
            let response = try await apiClientService.sendRequest(
                request,
                withEncodingBody: requestBody,
                decodeTo: ComAtprotoLexicon.Space.CreateSpaceOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
