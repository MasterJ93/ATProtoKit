//
//  ToolsOzoneInboxGetActionedSubjectMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Gets a subject belonging to the user account, including its moderation action history.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a subject belonging to the
    /// authenticated account, including its moderation action history from this moderation
    /// service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getActionedSubject`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getActionedSubject.json
    ///
    /// - Parameters:
    ///   - did: The decentralized identifier (DID) of the account to preview. Optional.
    ///   - subject: The DID or AT-URI of the subject to retrieve.
    ///   - limit: The number of actions in the array. Optional. Defaults to `50`. Can only choose
    ///   between `1` and `100`.
    ///   - cursor: The mark used to indicate the starting point for the next set of
    ///   results. Optional.
    /// - Returns: The subject with a page of its moderation action history, with an optional
    /// cursor to extend the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getActionedSubject(
        did: String? = nil,
        subject: String,
        limit: Int = 50,
        cursor: String? = nil
    ) async throws -> ToolsOzoneLexicon.Inbox.SubjectViewDetailDefinition {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.getActionedSubject") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        if let did {
            queryItems.append(("did", did))
        }

        queryItems.append(("subject", subject))

        let finalLimit = max(1, min(limit, 100))
        queryItems.append(("limit", "\(finalLimit)"))

        if let cursor {
            queryItems.append(("cursor", cursor))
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
                decodeTo: ToolsOzoneLexicon.Inbox.SubjectViewDetailDefinition.self
            )

            return response
        } catch {
            throw error
        }
    }
}
