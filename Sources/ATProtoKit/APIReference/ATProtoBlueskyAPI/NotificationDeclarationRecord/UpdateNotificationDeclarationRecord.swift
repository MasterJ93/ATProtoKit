//
//  UpdateNotificationDeclarationRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to update a notification declaration record to the user account
    /// in Bluesky.
    ///
    /// This can be used instead of creating your own method if you wish not to do so.
    ///
    /// - Parameters:
    ///   - allowSubscriptions: A setting that determines the group of user accounts that can
    ///   subscribe to the user account's activity.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func updateNotificationDeclarationRecord(
        allowSubscriptions: AppBskyLexicon.Notification.DeclarationRecord.AllowSubscriptions
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let notificationDeclarationRecord = AppBskyLexicon.Notification.DeclarationRecord(
            allowSubscriptions: allowSubscriptions
        )

        do {
            guard try await atProtoKitInstance.getRepositoryRecord(
                from: session.sessionDID,
                collection: "app.bsky.notification.declaration",
                recordKey: "self"
            ).value != nil else {
                throw ATProtoBlueskyError.recordNotFound(message: "Notification declaration record not found.")
            }

            return try await atProtoKitInstance.putRecord(
                repository: session.sessionDID,
                collection: "app.bsky.notification.declaration",
                recordKey: "self",
                record: UnknownType.record(notificationDeclarationRecord)
            )
        } catch {
            throw error
        }
    }
}
