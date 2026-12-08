//
//  AppBskyAgeassuranceGetStateMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Gets the Age Assurance state of the user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Returns server-computed Age Assurance
    /// state, if available, and any additional metadata needed to compute Age Assurance state
    /// client-side."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.getState`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/getState.json
    ///
    /// - Parameters:
    ///   - countryCode: The ISO 3166-1 alpha-2 country code of the user account's location.
    ///   - regionCode: The ISO 3166-2 region code of the user account's location. Optional.
    /// - Returns: The Age Assurance state and the metadata needed to compute it on the client.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getAgeAssuranceState(
        countryCode: String,
        regionCode: String? = nil
    ) async throws -> AppBskyLexicon.AgeAssurance.GetStateOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/app.bsky.ageassurance.getState") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("countryCode", countryCode))

        if let regionCode {
            queryItems.append(("regionCode", regionCode))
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
                requiresAuthorization: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: AppBskyLexicon.AgeAssurance.GetStateOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
