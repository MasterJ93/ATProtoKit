//
//  ToolsOzoneInboxAppealActionedSubjectMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoAdmin {

    /// Appeals a moderation action affecting the user account or its content.
    ///
    /// - Note: According to the AT Protocol specifications: "Appeal a moderation action affecting
    /// the user's account or content."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.appealActionedSubject`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/appealActionedSubject.json
    ///
    /// - Parameters:
    ///   - action: The moderation action being appealed. Optional.
    ///   - subject: The subject being appealed.
    ///   - reason: An explanation for the appeal. Optional. Limited to 2,000 characters.
    ///   - moderationTool: The moderation tool information for tracing the source of the
    ///   appeal. Optional.
    /// - Returns: The subject with the appeal applied.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func appealActionedSubject(
        action: ToolsOzoneLexicon.Inbox.AppealActionedSubjectRequestBody.ActionUnion? = nil,
        subject: ToolsOzoneLexicon.Inbox.SubjectUnion,
        reason: String? = nil,
        moderationTool: ComAtprotoLexicon.Moderation.CreateReportRequestBody.ModerationTool? = nil
    ) async throws -> ToolsOzoneLexicon.Inbox.SubjectViewDefinition {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/tools.ozone.inbox.appealActionedSubject") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ToolsOzoneLexicon.Inbox.AppealActionedSubjectRequestBody(
            action: action,
            subject: subject,
            reason: reason,
            moderationTool: moderationTool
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
                decodeTo: ToolsOzoneLexicon.Inbox.SubjectViewDefinition.self
            )

            return response
        } catch {
            throw error
        }
    }
}
