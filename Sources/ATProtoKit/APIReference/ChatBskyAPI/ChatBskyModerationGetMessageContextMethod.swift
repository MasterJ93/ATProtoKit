//
//  ChatBskyModerationGetMessageContextMethod.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-31.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBlueskyChat {

    /// Retrieves the message context as a moderator.
    /// 
    /// - Important: This is a moderator task and as such, regular users won't be able to access
    /// this; if they attempt to do so, an error will occur.
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.moderation.getMessageContext`][github] lexicon.
    /// 
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/chat/bsky/moderation/getMessageContext.json
    /// 
    /// - Parameters:
    ///   - conversationID: The ID of the conversation. Optional.
    ///   - messageID: The ID of the message.
    ///   - messagesBefore: The number of messages older than the message in `messageID`. Optional.
    ///   Defaults to `5`.
    ///   - messagesAfter: The number of messages younger than the message in `messageID`.
    ///   Optional. Defaults to `5`.
    ///   - maxInterleavedSystemMessages: The maximum number of system messages to include in each
    ///   gap between the returned messages. Optional. Defaults to `10`.
    /// - Returns: An array of messages. The array may contain system messages.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getMessageContext(
        from conversationID: String? = nil,
        messageID: String,
        messagesBefore: Int? = 5,
        messagesAfter: Int? = 5,
        maxInterleavedSystemMessages: Int? = 10
    ) async throws -> ChatBskyLexicon.Moderation.GetMessageContextOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/chat.bsky.moderation.getMessageContext") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        if let conversationID {
            queryItems.append(("convoId", conversationID))
        }

        queryItems.append(("messageId", messageID))

        if let messagesBefore {
            queryItems.append(("before", "\(messagesBefore)"))
        }

        if let messagesAfter {
            queryItems.append(("after", "\(messagesAfter)"))
        }

        if let maxInterleavedSystemMessages {
            let finalMaxInterleavedSystemMessages = max(0, min(maxInterleavedSystemMessages, 1_000))
            queryItems.append(("maxInterleavedSystemMessages", "\(finalMaxInterleavedSystemMessages)"))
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
                contentTypeValue: "application/json",
                requiresAuthorization: true,
                isRelatedToBskyChat: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ChatBskyLexicon.Moderation.GetMessageContextOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
