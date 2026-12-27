//
//  ComAtprotoManagedspaceCheckAccessMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Checks an account's read and write access to a managed space.
    ///
    /// - Important: This method is intended to be called by a server, such as a space host, a
    /// repository host, or a syncing service.
    ///
    /// - Note: According to the AT Protocol specifications: "Check an account's read and write
    /// access to a managed space. Called by the space host, implemented by the space's managing
    /// app. Requires service auth."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.managedspace.checkAccess`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/managedspace/checkAccess.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the account to check. Optional.
    ///   - clientID: The OAuth client ID of the requesting app. Optional.
    ///   - serviceEndpoint: The base URL of the service to send the request to.
    ///   - serviceToken: The service authentication token to send the request with.
    /// - Returns: Whether the account can read and write to the space.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func checkAccess(
        space: String,
        repositoryDID: String? = nil,
        clientID: String? = nil,
        serviceEndpoint: String,
        serviceToken: String
    ) async throws -> ComAtprotoLexicon.ManagedSpace.CheckAccessOutput {
        guard let requestURL = URL(string: serviceEndpoint)?
            .appendingURLPathComponent("xrpc")
            .appendingURLPathComponent("com.atproto.managedspace.checkAccess") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("space", space))

        if let repositoryDID {
            queryItems.append(("repo", repositoryDID))
        }

        if let clientID {
            queryItems.append(("clientId", clientID))
        }

        let queryURL: URL

        do {
            queryURL = try apiClientService.setQueryItems(
                for: requestURL,
                with: queryItems
            )

            let request = apiClientService.createRequest(
                forRequest: queryURL,
                andMethod: .get,
                acceptValue: "application/json",
                contentTypeValue: nil,
                authorizationValue: "Bearer \(serviceToken)"
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ComAtprotoLexicon.ManagedSpace.CheckAccessOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
