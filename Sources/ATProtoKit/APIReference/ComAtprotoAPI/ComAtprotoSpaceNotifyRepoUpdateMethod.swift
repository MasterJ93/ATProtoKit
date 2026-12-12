//
//  ComAtprotoSpaceNotifyRepoUpdateMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Notifies the space host that a space repository has been updated.
    ///
    /// - Important: This method is intended to be called by a server, such as a space host, a
    /// repository host, or a syncing service.
    ///
    /// - Note: According to the AT Protocol specifications: "Notify the space host that a space
    /// repo has been updated. Sent by repo hosts, with service auth."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.notifyRepoUpdate`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/notifyRepoUpdate.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the repository.
    ///   - repositoryRevision: The revision of the repository.
    ///   - data: The SHA-256 digest of the repository's state.
    ///   - serviceEndpoint: The base URL of the service to send the request to.
    ///   - serviceToken: The service authentication token to send the request with.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func notifyRepositoryUpdate(
        space: String,
        repositoryDID: String,
        repositoryRevision: String,
        data: Data,
        serviceEndpoint: String,
        serviceToken: String
    ) async throws {
        guard let requestURL = URL(string: "\(serviceEndpoint)/xrpc/com.atproto.space.notifyRepoUpdate") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.Space.NotifyRepositoryUpdateRequestBody(
            space: space,
            repositoryDID: repositoryDID,
            repositoryRevision: repositoryRevision,
            data: data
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
