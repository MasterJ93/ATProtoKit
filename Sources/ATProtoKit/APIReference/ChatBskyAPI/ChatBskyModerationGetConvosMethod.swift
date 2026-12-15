//
//  ChatBskyModerationGetConvosMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBlueskyChat {

    /// Retrieves conversations as a moderator.
    ///
    /// - Important: This is a moderator task and as such, regular users won't be able to access
    /// this; if they attempt to do so, an error will occur.
    ///
    /// - Note: `conversationIDs` will only take the first 100 items. Any additional items will
    /// be discarded.
    ///
    /// - Note: According to the AT Protocol specifications: "Gets existing conversations by their
    /// IDs, for moderation purposes. Does not require the requester to be a member of the
    /// conversations. Unknown IDs are silently omitted from the response."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.moderation.getConvos`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/moderation/getConvos.json
    ///
    /// - Parameter conversationIDs: An array of conversation IDs. Maximum amount is 100 items.
    /// - Returns: An array of moderation views of the conversations.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getModerationConversations(by conversationIDs: [String]) async throws -> ChatBskyLexicon.Moderation.GetConversationsOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/chat.bsky.moderation.getConvos") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        let cappedConversationIDsArray = conversationIDs.prefix(100)
        queryItems += cappedConversationIDsArray.map { ("convoIds", $0) }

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
                decodeTo: ChatBskyLexicon.Moderation.GetConversationsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
