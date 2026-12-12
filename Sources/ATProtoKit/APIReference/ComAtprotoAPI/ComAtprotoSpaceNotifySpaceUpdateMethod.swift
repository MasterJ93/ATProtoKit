//
//  ComAtprotoSpaceNotifySpaceUpdateMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Notifies a syncing service of an update to a space.
    ///
    /// - Important: This method is intended to be called by a server, such as a space host, a
    /// repository host, or a syncing service.
    ///
    /// - Note: According to the AT Protocol specifications: "Notify a syncing service of an update
    /// to a space. Sent by the space host to the notification endpoint registered through
    /// authorizeSpaceSync."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.notifySpaceUpdate`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/notifySpaceUpdate.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - token: The token the endpoint was registered with.
    ///   - update: The update to the space.
    ///   - serviceEndpoint: The base URL of the service to send the request to.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func notifySpaceUpdate(
        space: String,
        token: String,
        update: ComAtprotoLexicon.Space.NotifySpaceUpdateRequestBody.UpdateUnion,
        serviceEndpoint: String
    ) async throws {
        guard let requestURL = URL(string: "\(serviceEndpoint)/xrpc/com.atproto.space.notifySpaceUpdate") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.Space.NotifySpaceUpdateRequestBody(
            space: space,
            token: token,
            update: update
        )

        do {
            let request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .post,
                acceptValue: "application/json",
                contentTypeValue: "application/json",
                authorizationValue: nil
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
