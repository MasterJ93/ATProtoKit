//
//  ToolsOzoneInboxListNotificationsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Lists the moderation inbox notifications.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.listNotifications`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/listNotifications.json
    ///
    /// - Parameters:
    ///   - section: The section of the moderation inbox to list. Optional.
    ///   - reasons: An array of notification reasons to filter by. Optional.
    ///   - isUnreadOnly: Indicates whether to only list unread notifications. Optional. Defaults
    ///   to `false`.
    ///   - limit: The number of notifications in the array. Optional. Defaults to `50`. Can only
    ///   choose between `1` and `100`.
    ///   - cursor: The mark used to indicate the starting point for the next set of
    ///   results. Optional.
    ///   - did: The decentralized identifier (DID) of the account to preview. Optional.
    /// - Returns: An array of moderation inbox notifications, with an optional cursor to extend
    /// the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func listNotifications(
        section: ToolsOzoneLexicon.Inbox.Section? = nil,
        reasons: [ToolsOzoneLexicon.Inbox.NotificationDefinition.Reason]? = nil,
        isUnreadOnly: Bool? = false,
        limit: Int = 50,
        cursor: String? = nil,
        did: String? = nil
    ) async throws -> ToolsOzoneLexicon.Inbox.ListNotificationsOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.listNotifications") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        if let section {
            queryItems.append(("section", section.rawValue))
        }

        if let reasons {
            queryItems += reasons.map { ("reasons", $0.rawValue) }
        }

        if let isUnreadOnly {
            queryItems.append(("unreadOnly", "\(isUnreadOnly)"))
        }

        let finalLimit = max(1, min(limit, 100))
        queryItems.append(("limit", "\(finalLimit)"))

        if let cursor {
            queryItems.append(("cursor", cursor))
        }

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
                decodeTo: ToolsOzoneLexicon.Inbox.ListNotificationsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
