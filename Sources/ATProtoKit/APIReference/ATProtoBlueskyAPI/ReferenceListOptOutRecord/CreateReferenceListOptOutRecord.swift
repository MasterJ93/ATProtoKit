//
//  CreateReferenceListOptOutRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to create a reference list opt-out record to the user account
    /// in Bluesky.
    ///
    /// This is used for requesting that the user account be omitted from the public presentation
    /// of a reference list (such as the list within a starter pack).
    ///
    /// ```swift
    /// do {
    ///     let optOutResult = try await atProtoBluesky.createReferenceListOptOutRecord(
    ///         for: "at://did:plc:example/app.bsky.graph.list/3kabcde"
    ///     )
    ///
    ///     print(optOutResult)
    /// } catch {
    ///     throw error
    /// }
    /// ```
    ///
    /// - Note: This record is only enforced when the list's current purpose is
    /// ``AppBskyLexicon/Graph/ListPurpose/referencelist``. If you make a duplicate entry, the
    /// AppView will simply ignore it.
    ///
    /// - Parameters:
    ///   - listURI: The URI of the list. This must be a DID-based URI.
    ///   - createdAt: The date and time the record is created. Defaults to `Date()`.
    ///   - recordKey: The record key of the collection. Optional. Defaults to `nil`.
    ///   - shouldValidate: Indicates whether the record should be validated. Optional.
    ///   Defaults to `true`.
    ///   - swapCommit: Swaps out an operation based on the CID. Optional. Defaults to `nil`.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func createReferenceListOptOutRecord(
        for listURI: String,
        createdAt: Date = Date(),
        recordKey: String? = nil,
        shouldValidate: Bool? = true,
        swapCommit: String? = nil
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        do {
            let uri = try ATProtoTools().parseURI(listURI)
            guard try await atProtoKitInstance.getRepositoryRecord(
                from: uri.repository,
                collection: uri.collection,
                recordKey: uri.recordKey
            ).value != nil else {
                throw ATProtoBlueskyError.recordNotFound(message: "List record (\(listURI)) not found.")
            }

            let referenceListOptOutRecord = AppBskyLexicon.Graph.ReferenceListOptOutRecord(
                listURI: listURI,
                createdAt: createdAt
            )

            let record = try await atProtoKitInstance.createRecord(
                repositoryDID: session.sessionDID,
                collection: "app.bsky.graph.referencelistoptout",
                recordKey: recordKey ?? nil,
                shouldValidate: shouldValidate,
                record: UnknownType.record(referenceListOptOutRecord),
                swapCommit: swapCommit ?? nil
            )

            try await Task.sleep(nanoseconds: 500_000_000)

            return record
        } catch {
            throw error
        }
    }
}
