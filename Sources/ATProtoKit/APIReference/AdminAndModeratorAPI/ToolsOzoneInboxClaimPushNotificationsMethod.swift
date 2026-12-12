//
//  ToolsOzoneInboxClaimPushNotificationsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Claims pending push notifications.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.claimPushNotifications`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/claimPushNotifications.json
    ///
    /// - Parameter limit: The number of push notifications to claim. Optional. Defaults to `50`.
    /// Can only choose between `1` and `100`.
    /// - Returns: An array of claimed push notifications, along with the number of push
    /// notifications that were processed, expired, and suppressed.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func claimPushNotifications(
        limit: Int = 50
    ) async throws -> ToolsOzoneLexicon.Inbox.ClaimPushNotificationsOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.claimPushNotifications") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let finalLimit = max(1, min(limit, 100))

        let requestBody = ToolsOzoneLexicon.Inbox.ClaimPushNotificationsRequestBody(
            limit: finalLimit
        )

        do {
            let request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .post,
                acceptValue: "application/json",
                contentTypeValue: "application/json",
                requiresAuthorization: true,
                proxyValue: "did:plc:ar7c4by46qjdydhdevvrndac#atproto_labeler"
            )
            let response = try await apiClientService.sendRequest(
                request,
                withEncodingBody: requestBody,
                decodeTo: ToolsOzoneLexicon.Inbox.ClaimPushNotificationsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
