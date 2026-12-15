//
//  ChatBskyActorGetStatusMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBlueskyChat {

    /// Retrieves the chat status of the user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Get the authenticated viewer's chat
    /// status: whether their account is chat-disabled and whether their group-membership additions
    /// are restricted to accounts they follow."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.actor.getStatus`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/actor/getStatus.json
    ///
    /// - Returns: The chat status of the user account, including whether the user account is
    /// disabled from chatting, whether it can create group conversations, and the maximum number
    /// of members in a group conversation.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getStatus() async throws -> ChatBskyLexicon.Actor.GetStatusOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/chat.bsky.actor.getStatus") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        do {
            let request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .get,
                acceptValue: "application/json",
                contentTypeValue: nil,
                requiresAuthorization: true,
                isRelatedToBskyChat: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ChatBskyLexicon.Actor.GetStatusOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
