//
//  ToolsOzoneInboxGetReportMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Gets a moderation report submitted by the user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a moderation report submitted by
    /// the authenticated account to this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getReport`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getReport.json
    ///
    /// - Parameters:
    ///   - did: The decentralized identifier (DID) of the reporter to preview. Optional.
    ///   - id: The ID of the report to retrieve.
    /// - Returns: The moderation report, along with its resolution if the report is resolved.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getInboxReport(
        did: String? = nil,
        id: Int
    ) async throws -> ToolsOzoneLexicon.Inbox.GetReportOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.getReport") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        if let did {
            queryItems.append(("did", did))
        }

        queryItems.append(("id", "\(id)"))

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
                decodeTo: ToolsOzoneLexicon.Inbox.GetReportOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
