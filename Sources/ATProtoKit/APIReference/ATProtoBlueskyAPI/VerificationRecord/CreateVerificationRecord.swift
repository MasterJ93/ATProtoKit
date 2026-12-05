//
//  CreateVerificationRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// Creates a verification record to verify a specific user account.
    ///
    /// - Note: Verifications are only considered valid by an app if issued by a user account the
    /// app considers trusted. The verification is also only valid if the subject's current handle
    /// and display name match the ones at the time of verifying.
    ///
    /// - Parameters:
    ///   - actorDID: The decentralized identifier (DID) for the user account to verify.
    ///   - handle: The handle of the user account at the moment of verifying.
    ///   - displayName: The display name of the user account at the moment of verifying.
    ///   - createdAt: The date and time the verification record is created. Defaults to `Date()`.
    ///   - recordKey: The record key of the collection. Optional. Defaults to `nil`.
    ///   - shouldValidate: Indicates whether the record should be validated. Optional.
    ///   Defaults to `true`.
    ///   - swapCommit: Swaps out an operation based on the CID. Optional. Defaults to `nil`.
    /// - Returns: A
    /// ``ComAtprotoLexicon/Repository/StrongReference``
    /// structure which represents the record that was successfully created.
    public func createVerificationRecord(
        actorDID: String,
        handle: String,
        displayName: String,
        createdAt: Date = Date(),
        recordKey: String? = nil,
        shouldValidate: Bool? = true,
        swapCommit: String? = nil
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let verificationRecord = AppBskyLexicon.Graph.VerificationRecord(
            subject: actorDID,
            handle: handle,
            displayName: displayName,
            createdAt: createdAt
        )

        do {
            let record = try await atProtoKitInstance.createRecord(
                repositoryDID: session.sessionDID,
                collection: "app.bsky.graph.verification",
                recordKey: recordKey,
                shouldValidate: shouldValidate,
                record: UnknownType.record(verificationRecord),
                swapCommit: swapCommit
            )

            try await Task.sleep(nanoseconds: 500_000_000)

            return record
        } catch {
            throw error
        }
    }
}
