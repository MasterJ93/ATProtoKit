//
//  ComAtprotoMemberspacePutMembersMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Adds members to a space, or updates the access of existing members.
    ///
    /// - Note: According to the AT Protocol specifications: "Add members to a space, or update
    /// existing members' access, in a single commit. Requires auth as the space authority,
    /// implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.memberspace.putMembers`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/memberspace/putMembers.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - members: An array of members to add or update.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func putMembers(
        space: String,
        members: [ComAtprotoLexicon.MemberSpace.MemberDefinition]
    ) async throws {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.memberspace.putMembers") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.MemberSpace.PutMembersRequestBody(
            space: space,
            members: members
        )

        do {
            let request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .post,
                acceptValue: "application/json",
                contentTypeValue: "application/json",
                requiresAuthorization: true
            )

            _ = try await apiClientService.sendRequest(
                request,
                withEncodingBody: requestBody
            )
        } catch {
            throw error
        }
    }
}
