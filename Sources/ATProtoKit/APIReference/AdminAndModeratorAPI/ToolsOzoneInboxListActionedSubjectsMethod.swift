//
//  ToolsOzoneInboxListActionedSubjectsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Lists subjects belonging to the user account that have moderation actions.
    ///
    /// - Note: According to the AT Protocol specifications: "List subjects belonging to the
    /// authenticated account that have moderation actions from this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.listActionedSubjects`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/listActionedSubjects.json
    ///
    /// - Parameters:
    ///   - did: The decentralized identifier (DID) of the account to preview. Optional.
    ///   - filter: The filter for the subject activity. Optional. Defaults to `.all`.
    ///   - sortField: The field to sort results by. Optional. Defaults to `.updatedAt`.
    ///   - sortDirection: The direction to sort results. Optional. Defaults to `.descending`.
    ///   - limit: The number of subjects in the array. Optional. Defaults to `50`. Can only choose
    ///   between `1` and `100`.
    ///   - cursor: The mark used to indicate the starting point for the next set of
    ///   results. Optional.
    /// - Returns: An array of subjects with moderation actions, with an optional cursor to extend
    /// the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func listActionedSubjects(
        did: String? = nil,
        filter: ToolsOzoneLexicon.Inbox.ListActionedSubjects.Filter? = .all,
        sortField: ToolsOzoneLexicon.Inbox.ListActionedSubjects.SortField? = .updatedAt,
        sortDirection: ToolsOzoneLexicon.Inbox.ListActionedSubjects.SortDirection? = .descending,
        limit: Int = 50,
        cursor: String? = nil
    ) async throws -> ToolsOzoneLexicon.Inbox.ListActionedSubjectsOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.listActionedSubjects") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        if let did {
            queryItems.append(("did", did))
        }

        if let filter {
            queryItems.append(("filter", filter.rawValue))
        }

        if let sortField {
            queryItems.append(("sortField", sortField.rawValue))
        }

        if let sortDirection {
            queryItems.append(("sortDirection", sortDirection.rawValue))
        }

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
                decodeTo: ToolsOzoneLexicon.Inbox.ListActionedSubjectsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
