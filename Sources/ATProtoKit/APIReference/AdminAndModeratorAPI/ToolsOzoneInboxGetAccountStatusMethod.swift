//
//  ToolsOzoneInboxGetAccountStatusMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Gets the user account's current standing with the moderation service.
    ///
    /// - Note: According to the AT Protocol specifications: "Get the authenticated account's
    /// current standing with this moderation service."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.getAccountStatus`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/getAccountStatus.json
    ///
    /// - Parameter did: The decentralized identifier (DID) of the account to preview. Optional.
    /// - Returns: The standing of the account with the moderation service.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getAccountStatus(
        did: String? = nil
    ) async throws -> ToolsOzoneLexicon.Inbox.GetAccountStatusOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.getAccountStatus") else {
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
                decodeTo: ToolsOzoneLexicon.Inbox.GetAccountStatusOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
