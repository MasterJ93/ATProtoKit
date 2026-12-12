//
//  AppBskyAgeassuranceGetConfigMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Gets the Age Assurance configuration for use on the client.
    ///
    /// - Note: According to the AT Protocol specifications: "Returns Age Assurance configuration for
    /// use on the client."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.getConfig`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/getConfig.json
    ///
    /// - Returns: The Age Assurance configuration for each region.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getAgeAssuranceConfiguration() async throws -> AppBskyLexicon.AgeAssurance.ConfigDefinition {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/app.bsky.ageassurance.getConfig") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        do {
            let request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .get,
                acceptValue: "application/json",
                contentTypeValue: nil,
                requiresAuthorization: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: AppBskyLexicon.AgeAssurance.ConfigDefinition.self
            )

            return response
        } catch {
            throw error
        }
    }
}
