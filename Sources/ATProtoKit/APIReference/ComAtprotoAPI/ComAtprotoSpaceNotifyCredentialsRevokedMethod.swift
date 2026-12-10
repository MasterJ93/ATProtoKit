//
//  ComAtprotoSpaceNotifyCredentialsRevokedMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Notifies a repository host that space credentials have been revoked.
    ///
    /// - Important: This method is intended to be called by a server, such as a space host, a
    /// repository host, or a syncing service.
    ///
    /// - Note: According to the AT Protocol specifications: "Notify a repo host that space
    /// credentials have been revoked. Sent by the space host. Requires service auth, implemented by
    /// PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.notifyCredentialsRevoked`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/notifyCredentialsRevoked.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - credentials: An array of the IDs of the revoked credentials.
    ///   - serviceEndpoint: The base URL of the service to send the request to.
    ///   - serviceToken: The service authentication token to send the request with.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func notifyCredentialsRevoked(
        space: String,
        credentials: [String],
        serviceEndpoint: String,
        serviceToken: String
    ) async throws {
        guard let requestURL = URL(string: "\(serviceEndpoint)/xrpc/com.atproto.space.notifyCredentialsRevoked") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.Space.NotifyCredentialsRevokedRequestBody(
            space: space,
            credentials: credentials
        )

        do {
            let request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .post,
                acceptValue: "application/json",
                contentTypeValue: "application/json",
                authorizationValue: "Bearer \(serviceToken)"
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
