//
//  ToolsOzoneInboxPutNotificationPreferencesMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Updates the moderation push notification preferences.
    ///
    /// - Note: According to the AT Protocol specifications: "Update the authenticated account's
    /// moderation push notification preferences. Only provided categories are updated; omitted
    /// categories retain their values. At least one category must be provided. Returns all three
    /// preferences. These preferences do not hide in-app inbox activity."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.putNotificationPreferences`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/putNotificationPreferences.json
    ///
    /// - Parameters:
    ///   - reports: Indicates whether to notify about the outcomes of reports. Optional.
    ///   - account: Indicates whether to notify about moderation actions against the account or its
    ///   content. Optional.
    ///   - labels: Indicates whether to notify about labels applied to or removed from the account
    ///   or its content. Optional.
    /// - Returns: The updated moderation push notification preferences.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func putNotificationPreferences(
        reports: Bool? = nil,
        account: Bool? = nil,
        labels: Bool? = nil
    ) async throws -> ToolsOzoneLexicon.Inbox.PutNotificationPreferencesOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.putNotificationPreferences") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ToolsOzoneLexicon.Inbox.PutNotificationPreferencesRequestBody(
            reports: reports,
            account: account,
            labels: labels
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
                decodeTo: ToolsOzoneLexicon.Inbox.PutNotificationPreferencesOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
