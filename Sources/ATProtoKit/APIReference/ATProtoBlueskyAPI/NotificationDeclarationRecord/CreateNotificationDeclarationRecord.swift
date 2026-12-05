//
//  CreateNotificationDeclarationRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to create a notification declaration record to the user account
    /// in Bluesky.
    ///
    /// This is used for declaring which group of user accounts can subscribe to the user
    /// account's activity.
    ///
    /// - Note: If this record doesn't exist in the user account's repository, the default
    /// will be `.followers`.
    ///
    /// - Parameters:
    ///   - allowSubscriptions: A setting that determines the group of user accounts that can
    ///   subscribe to the user account's activity.
    ///   - shouldValidate: Indicates whether the record should be validated. Optional.
    ///   Defaults to `true`.
    ///   - swapCommit: Swaps out an operation based on the CID. Optional. Defaults to `nil`.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func createNotificationDeclarationRecord(
        allowSubscriptions: AppBskyLexicon.Notification.DeclarationRecord.AllowSubscriptions,
        shouldValidate: Bool? = true,
        swapCommit: String? = nil
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let notificationDeclarationRecord = AppBskyLexicon.Notification.DeclarationRecord(
            allowSubscriptions: allowSubscriptions
        )

        do {
            let record = try await atProtoKitInstance.createRecord(
                repositoryDID: session.sessionDID,
                collection: "app.bsky.notification.declaration",
                recordKey: "self",
                shouldValidate: shouldValidate,
                record: UnknownType.record(notificationDeclarationRecord),
                swapCommit: swapCommit ?? nil
            )

            try await Task.sleep(nanoseconds: 500_000_000)

            return record
        } catch {
            throw error
        }
    }
}
