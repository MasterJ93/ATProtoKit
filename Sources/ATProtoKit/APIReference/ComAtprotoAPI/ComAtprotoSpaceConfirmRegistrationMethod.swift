//
//  ComAtprotoSpaceConfirmRegistrationMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Confirms a new notification registration.
    ///
    /// - Important: This method is intended to be called by a server, such as a space host, a
    /// repository host, or a syncing service.
    ///
    /// - Note: According to the AT Protocol specifications: "Confirm a new notification
    /// registration. Called by the space host on an endpoint passed to authorizeSpaceSync, before
    /// registering it. The syncing service checks that it issued the token for the space, and
    /// echoes back the challenge."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.confirmRegistration`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/confirmRegistration.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - token: The token the endpoint was registered with.
    ///   - challenge: The challenge to echo back.
    ///   - serviceEndpoint: The base URL of the service to send the request to.
    /// - Returns: The challenge that was echoed back.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func confirmRegistration(
        space: String,
        token: String,
        challenge: String,
        serviceEndpoint: String
    ) async throws -> ComAtprotoLexicon.Space.ConfirmRegistrationOutput {
        guard let requestURL = URL(string: "\(serviceEndpoint)/xrpc/com.atproto.space.confirmRegistration") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.Space.ConfirmRegistrationRequestBody(
            space: space,
            token: token,
            challenge: challenge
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
                decodeTo: ComAtprotoLexicon.Space.ConfirmRegistrationOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
