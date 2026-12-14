//
//  ChatBskyConvoGetUnreadCountsMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-14.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBlueskyChat {

    /// Retrieves the number of unread conversations.
    ///
    /// - Note: According to the AT Protocol specifications: "Returns unread conversation counts
    /// for conversations that are unlocked, not muted, split by convo status. Direct convos are
    /// excluded when a block relationship exists between the actor and the other member, or when
    /// the other member's account is deleted or deactivated. Group convos are considered unread if
    /// they have unread join request counts."
    ///
    /// - SeeAlso: This is based on the [`chat.bsky.convo.getUnreadCounts`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/chat/bsky/convo/getUnreadCounts.json
    ///
    /// - Parameter includeGroupChats: Determines whether group conversations are included in the
    /// counts. Optional. Defaults to `true`.
    /// - Returns: The number of unread accepted conversations and unread conversation requests.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getUnreadCounts(includeGroupChats: Bool? = true) async throws -> ChatBskyLexicon.Conversation.GetUnreadCountsOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/chat.bsky.convo.getUnreadCounts") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        var queryItems = [(String, String)]()

        if let includeGroupChats {
            queryItems.append(("includeGroupChats", "\(includeGroupChats)"))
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
                isRelatedToBskyChat: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ChatBskyLexicon.Conversation.GetUnreadCountsOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
