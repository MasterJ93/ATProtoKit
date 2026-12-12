//
//  AppBskyAgeassuranceBeginMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Begins the Age Assurance process for the user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Initiate Age Assurance for an account."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.ageassurance.begin`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/ageassurance/begin.json
    ///
    /// - Parameters:
    ///   - email: The email address used to receive Age Assurance instructions.
    ///   - language: The preferred language of the user account for the Age Assurance process.
    ///   - countryCode: The ISO 3166-1 alpha-2 country code of the user account's location.
    ///   - regionCode: The ISO 3166-2 region code of the user account's location. Optional.
    /// - Returns: The current state of the Age Assurance process.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func beginAgeAssurance(
        email: String,
        language: String,
        countryCode: String,
        regionCode: String? = nil
    ) async throws -> AppBskyLexicon.AgeAssurance.StateDefinition {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/app.bsky.ageassurance.begin") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = AppBskyLexicon.AgeAssurance.BeginRequestBody(
            email: email,
            language: language,
            countryCode: countryCode,
            regionCode: regionCode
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
                decodeTo: AppBskyLexicon.AgeAssurance.StateDefinition.self
            )

            return response
        } catch {
            throw error
        }
    }
}
