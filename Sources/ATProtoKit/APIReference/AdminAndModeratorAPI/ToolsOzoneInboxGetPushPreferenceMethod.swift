//
//  ToolsOzoneInboxGetPushPreferenceMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Gets whether push notifications are enabled for a recipient in a category.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getPushPreference`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getPushPreference.json
    ///
    /// - Parameters:
    ///   - recipientDID: The decentralized identifier (DID) of the recipient.
    ///   - category: The category of the push notification preference.
    /// - Returns: Whether push notifications are enabled for the category.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getPushPreference(
        recipientDID: String,
        category: ToolsOzoneLexicon.Inbox.GetPushPreference.Category
    ) async throws -> ToolsOzoneLexicon.Inbox.GetPushPreferenceOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.getPushPreference") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("recipientDid", recipientDID))
        queryItems.append(("category", category.rawValue))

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
                requiresAuthorization: true,
                proxyValue: "did:plc:ar7c4by46qjdydhdevvrndac#atproto_labeler"
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ToolsOzoneLexicon.Inbox.GetPushPreferenceOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
