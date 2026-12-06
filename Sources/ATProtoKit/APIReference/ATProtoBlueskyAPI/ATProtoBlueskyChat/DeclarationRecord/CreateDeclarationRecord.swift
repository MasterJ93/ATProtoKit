//
//  CreateDeclarationRecord.swift
//
//
//  Created by Christopher Jr Riley on 2024-06-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to create a Bluesky chat declaration record to the user account
    /// in Bluesky.
    ///
    /// This is used for declaring who can message the user account, and who can invite the user
    /// account to group conversations.
    ///
    /// - Parameters:
    ///   - allowIncoming: A rule that states who can message the user account.
    ///   - allowGroupInvites: A rule that states who can invite the user account to group
    ///   conversations. Optional. Defaults to `nil`.
    ///   - shouldValidate: Indicates whether the record should be validated. Optional.
    ///   Defaults to `true`.
    ///   - swapCommit: Swaps out an operation based on the CID. Optional. Defaults to `nil`.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func createDeclarationRecord(
        allowIncoming: ChatBskyLexicon.Actor.DeclarationRecord.AllIncoming,
        allowGroupInvites: ChatBskyLexicon.Actor.DeclarationRecord.AllIncoming? = nil,
        shouldValidate: Bool? = true,
        swapCommit: String? = nil
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let declarationRecord = ChatBskyLexicon.Actor.DeclarationRecord(
            allowIncoming: allowIncoming,
            allowGroupInvites: allowGroupInvites
        )

        do {
            let record = try await atProtoKitInstance.createRecord(
                repositoryDID: session.sessionDID,
                collection: "chat.bsky.actor.declaration",
                recordKey: "self",
                shouldValidate: shouldValidate,
                record: UnknownType.record(declarationRecord),
                swapCommit: swapCommit ?? nil
            )

            try await Task.sleep(nanoseconds: 500_000_000)

            return record
        } catch {
            throw error
        }
    }
}
