//
//  ToolsOzoneInboxAckPushNotificationsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Acknowledges claimed push notifications.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.ackPushNotifications`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/ackPushNotifications.json
    ///
    /// - Parameter items: An array of claimed push notifications to acknowledge. Limited to
    /// 100 items.
    /// - Returns: An array of the IDs of the acknowledged push notifications.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func acknowledgePushNotifications(
        _ items: [ToolsOzoneLexicon.Inbox.AcknowledgePushNotifications.Item]
    ) async throws -> ToolsOzoneLexicon.Inbox.AcknowledgePushNotificationsOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.ackPushNotifications") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ToolsOzoneLexicon.Inbox.AcknowledgePushNotificationsRequestBody(
            items: items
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
                decodeTo: ToolsOzoneLexicon.Inbox.AcknowledgePushNotificationsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
