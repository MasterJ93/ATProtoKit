//
//  UpdateDeclarationRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to update a Bluesky chat declaration record to the user account
    /// in Bluesky.
    ///
    /// This can be used instead of creating your own method if you wish not to do so.
    ///
    /// - Parameters:
    ///   - allowIncoming: A rule that states who can message the user account.
    ///   - allowGroupInvites: A rule that states who can invite the user account to group
    ///   conversations. Optional. Defaults to `nil`.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func updateDeclarationRecord(
        allowIncoming: ChatBskyLexicon.Actor.DeclarationRecord.AllIncoming,
        allowGroupInvites: ChatBskyLexicon.Actor.DeclarationRecord.AllIncoming? = nil
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let declarationRecord = ChatBskyLexicon.Actor.DeclarationRecord(
            allowIncoming: allowIncoming,
            allowGroupInvites: allowGroupInvites
        )

        do {
            guard try await atProtoKitInstance.getRepositoryRecord(
                from: session.sessionDID,
                collection: "chat.bsky.actor.declaration",
                recordKey: "self"
            ).value != nil else {
                throw ATProtoBlueskyError.recordNotFound(message: "Bluesky chat declaration record not found.")
            }

            return try await atProtoKitInstance.putRecord(
                repository: session.sessionDID,
                collection: "chat.bsky.actor.declaration",
                recordKey: "self",
                record: UnknownType.record(declarationRecord)
            )
        } catch {
            throw error
        }
    }
}
