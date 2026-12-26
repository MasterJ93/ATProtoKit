//
//  AppBskyLabelerGetServicesMethod.swift
//
//
//  Created by Christopher Jr Riley on 2024-03-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Gets information about various labeler services.
    /// 
    /// - Note: According to the AT Protocol specifications: "Get information about a list of
    /// labeler services."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.labeler.getServices`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/labeler/getServices.json
    ///
    /// - Parameters:
    ///   - labelerDIDs: An array of decentralized identifiers (DIDs) of labeler services.
    ///   - isDetailed: Indicates whether the information is detailed. Optional.
    /// - Returns: An array of labeler views.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getLabelerServices(
        labelerDIDs: [String],
        isDetailed: Bool? = nil
    ) async throws -> AppBskyLexicon.Labeler.GetServicesOutput {
        let session = try await self.getUserSession()
        let requiresAuthorization = session != nil

        let sessionURL = session?.serviceEndpoint.absoluteString ?? self.pdsURL
        guard let requestURL = URL(string: sessionURL)?
            .appendingURLPathComponent("xrpc")
            .appendingURLPathComponent("app.bsky.labeler.getServices") else {
            throw ATRequestPrepareError.invalidFormat
        }

        var queryItems = [(String, String)]()

        if let isDetailed {
			queryItems += [("detailed", "\(isDetailed)")]
		}
        queryItems += labelerDIDs.map { ("dids", $0) }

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
                requiresAuthorization: requiresAuthorization
            )
            let response = try await apiClientService.sendRequest(
                request, decodeTo:
                AppBskyLexicon.Labeler.GetServicesOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
