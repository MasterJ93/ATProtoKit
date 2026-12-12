//
//  ToolsOzoneInboxGetUnreadCountMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Gets the number of unread items in the moderation inbox.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getUnreadCount`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getUnreadCount.json
    ///
    /// - Parameters:
    ///   - section: The section of the moderation inbox to count. Optional.
    ///   - did: The decentralized identifier (DID) of the account to preview. Optional.
    /// - Returns: The number of unread items in each section of the moderation inbox.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getUnreadCount(
        section: ToolsOzoneLexicon.Inbox.Section? = nil,
        did: String? = nil
    ) async throws -> ToolsOzoneLexicon.Inbox.GetUnreadCountOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.getUnreadCount") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        if let section {
            queryItems.append(("section", section.rawValue))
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
                decodeTo: ToolsOzoneLexicon.Inbox.GetUnreadCountOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
