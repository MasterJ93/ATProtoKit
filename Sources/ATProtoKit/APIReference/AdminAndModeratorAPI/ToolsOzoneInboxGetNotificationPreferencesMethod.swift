//
//  ToolsOzoneInboxGetNotificationPreferencesMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Gets the moderation push notification preferences.
    ///
    /// - Note: According to the AT Protocol specifications: "Get moderation push notification
    /// preferences for report outcomes, account actions, and labeling. Returns all three
    /// categories, defaulting to enabled for an account without saved preferences."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getNotificationPreferences`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getNotificationPreferences.json
    ///
    /// - Parameter did: The decentralized identifier (DID) of the account to preview. Optional.
    /// - Returns: The moderation push notification preferences.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getNotificationPreferences(
        did: String? = nil
    ) async throws -> ToolsOzoneLexicon.Inbox.GetNotificationPreferencesOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.getNotificationPreferences") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        if let did {
            queryItems.append(("did", did))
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
                requiresAuthorization: true,
                proxyValue: "did:plc:ar7c4by46qjdydhdevvrndac#atproto_labeler"
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ToolsOzoneLexicon.Inbox.GetNotificationPreferencesOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
