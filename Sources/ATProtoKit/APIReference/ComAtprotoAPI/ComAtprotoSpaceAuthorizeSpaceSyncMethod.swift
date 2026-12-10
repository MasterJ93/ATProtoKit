//
//  ComAtprotoSpaceAuthorizeSpaceSyncMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Authorizes the syncing of a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Authorize syncing a space, returning a
    /// new credential for reading data across it and the space's current revision, and optionally
    /// registering for notifications of updates to it. Depending on the space's policy, a
    /// delegation token and/or client attestation may be required. Implemented by the space host."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.authorizeSpaceSync`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/authorizeSpaceSync.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - credentialKey: The P-256 `did:key` that the credential is bound to.
    ///   - delegationToken: The delegation token obtained from ``getDelegationToken(space:)``.
    ///   Optional.
    ///   - clientAttestation: The client attestation. Optional.
    ///   - notify: The endpoint to be notified of updates to the space. Optional.
    /// - Returns: A credential for reading data across the space, with the space's current
    /// revision.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func authorizeSpaceSync(
        space: String,
        credentialKey: String,
        delegationToken: String? = nil,
        clientAttestation: String? = nil,
        notify: ComAtprotoLexicon.Space.AuthorizeSpaceSync.Notify? = nil
    ) async throws -> ComAtprotoLexicon.Space.AuthorizeSpaceSyncOutput {
        guard space.hasPrefix("at:space/"),
              let spaceDID = space.dropFirst("at:space/".count).split(separator: "/").first else {
            throw ATRequestPrepareError.invalidFormat
        }

        let host = try await self.atidentityResolver.resolvePDSEndpoint(from: String(spaceDID))

        guard let requestURL = URL(string: "\(host)/xrpc/com.atproto.space.authorizeSpaceSync") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.Space.AuthorizeSpaceSyncRequestBody(
            space: space,
            credentialKey: credentialKey,
            delegationToken: delegationToken,
            clientAttestation: clientAttestation,
            notify: notify
        )

        do {
            let request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .post,
                acceptValue: "application/json",
                contentTypeValue: "application/json",
                authorizationValue: nil
            )
            let response = try await apiClientService.sendRequest(
                request,
                withEncodingBody: requestBody,
                decodeTo: ComAtprotoLexicon.Space.AuthorizeSpaceSyncOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
