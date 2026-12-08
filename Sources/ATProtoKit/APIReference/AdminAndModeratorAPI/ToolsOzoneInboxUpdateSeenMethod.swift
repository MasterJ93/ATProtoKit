//
//  ToolsOzoneInboxUpdateSeenMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Marks sections of the moderation inbox as seen.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.updateSeen`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/updateSeen.json
    ///
    /// - Parameters:
    ///   - sections: An array of sections to mark as seen.
    ///   - seenAt: The date and time up to which the sections are marked as seen. Optional.
    /// - Returns: The earliest resulting date and time the requested sections were marked as seen.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func updateSeen(
        sections: [ToolsOzoneLexicon.Inbox.Section],
        seenAt: Date? = nil
    ) async throws -> ToolsOzoneLexicon.Inbox.UpdateSeenOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.updateSeen") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ToolsOzoneLexicon.Inbox.UpdateSeenRequestBody(
            sections: sections,
            seenAt: seenAt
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
                decodeTo: ToolsOzoneLexicon.Inbox.UpdateSeenOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
