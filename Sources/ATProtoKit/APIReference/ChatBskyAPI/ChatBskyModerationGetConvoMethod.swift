//
//  ChatBskyModerationGetConvoMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBlueskyChat {

    /// Retrieves a conversation as a moderator.
    ///
    /// - Important: This is a moderator task and as such, regular users won't be able to access
    /// this; if they attempt to do so, an error will occur.
    ///
    /// - Note: According to the AT Protocol specifications: "Gets an existing conversation by its
    /// ID, for moderation purposes. Does not require the requester to be a member of
    /// the conversation."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.moderation.getConvo`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/getConvo.json
    ///
    /// - Parameter conversationID: The ID of the conversation.
    /// - Returns: A moderation view of the conversation.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getModerationConversation(by conversationID: String) async throws -> ChatBskyLexicon.Moderation.GetConversationOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/chat.bsky.moderation.getConvo") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        queryItems.append(("convoId", conversationID))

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
                isRelatedToBskyChat: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ChatBskyLexicon.Moderation.GetConversationOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
