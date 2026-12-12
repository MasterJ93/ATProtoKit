//
//  ToolsOzoneInboxListReportsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Lists moderation reports submitted by the user account.
    ///
    /// - Note: According to the AT Protocol specifications: "List moderation reports submitted by
    /// the authenticated account to this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.listReports`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/listReports.json
    ///
    /// - Parameters:
    ///   - did: The decentralized identifier (DID) of the reporter to preview. Optional.
    ///   - filter: The filter for the report activity. Optional. Defaults to `.all`.
    ///   - sortField: The field to sort results by. Optional. Defaults to `.updatedAt`.
    ///   - sortDirection: The direction to sort results. Optional. Defaults to `.descending`.
    ///   - limit: The number of reports in the array. Optional. Defaults to `50`. Can only choose
    ///   between `1` and `100`.
    ///   - cursor: The mark used to indicate the starting point for the next set of
    ///   results. Optional.
    /// - Returns: An array of moderation reports, with an optional cursor to extend the array.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func listReports(
        did: String? = nil,
        filter: ToolsOzoneLexicon.Inbox.ListReports.Filter? = .all,
        sortField: ToolsOzoneLexicon.Inbox.ListReports.SortField? = .updatedAt,
        sortDirection: ToolsOzoneLexicon.Inbox.ListReports.SortDirection? = .descending,
        limit: Int = 50,
        cursor: String? = nil
    ) async throws -> ToolsOzoneLexicon.Inbox.ListReportsOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.listReports") else {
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
                decodeTo: ToolsOzoneLexicon.Inbox.ListReportsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
