//
//  CreateServiceRecord.swift
//
//
//  Created by Christopher Jr Riley on 2024-06-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to create a labeler service record to the user account in Bluesky.
    ///
    /// This can be used instead of creating your own method if you wish not to do so.
    ///
    /// A labeler service record declares that the user account is a labeler, and contains the
    /// policies the labeler adheres to.
    ///
    /// ```swift
    /// do {
    ///     let serviceResult = try await atProtoBluesky.createServiceRecord(
    ///         policies: AppBskyLexicon.Labeler.LabelerPolicies(
    ///             labelValues: ["spoiler"],
    ///             labelValueDefinitions: nil
    ///         ),
    ///         subjectTypes: [.account, .record]
    ///     )
    ///
    ///     print(serviceResult)
    /// } catch {
    ///     throw error
    /// }
    /// ```
    ///
    /// - Parameters:
    ///   - policies: The policies the labeler service adheres to.
    ///   - labels: An array of labels made by the user. Optional. Defaults to `nil`.
    ///   - reasonTypes: An array of report reason codes that the labeler service is authorized to
    ///   review and take action on. Optional. Defaults to `nil`.
    ///   - subjectTypes: An array of the types of subjects the labeler service accepts reports on.
    ///   Optional. Defaults to `nil`.
    ///   - subjectCollections: An array of Namespaced Identifiers (NSIDs) for records that can be
    ///   reported to the labeler service. Optional. Defaults to `nil`.
    ///   - creationDate: The date of the labeler service record. Defaults to `Date.now`.
    ///   - shouldValidate: Indicates whether the record should be validated. Optional.
    ///   Defaults to `true`.
    ///   - swapCommit: Swaps out an operation based on the CID. Optional. Defaults to `nil`.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func createServiceRecord(
        policies: AppBskyLexicon.Labeler.LabelerPolicies,
        labels: ComAtprotoLexicon.Label.SelfLabelsDefinition? = nil,
        reasonTypes: [ComAtprotoLexicon.Moderation.ReasonTypeDefinition]? = nil,
        subjectTypes: [ComAtprotoLexicon.Moderation.SubjectTypeDefinition]? = nil,
        subjectCollections: [String]? = nil,
        creationDate: Date = Date(),
        shouldValidate: Bool? = true,
        swapCommit: String? = nil
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        // labels
        var selfLabels: AppBskyLexicon.Labeler.ServiceRecord.LabelsUnion? = nil
        if let labels = labels {
            selfLabels = .selfLabels(labels)
        }

        let serviceRecord = AppBskyLexicon.Labeler.ServiceRecord(
            policies: policies,
            labels: selfLabels,
            createdAt: creationDate,
            reasonTypes: reasonTypes,
            subjectTypes: subjectTypes,
            subjectCollections: subjectCollections
        )

        do {
            let record = try await atProtoKitInstance.createRecord(
                repositoryDID: session.sessionDID,
                collection: "app.bsky.labeler.service",
                recordKey: "self",
                shouldValidate: shouldValidate,
                record: UnknownType.record(serviceRecord),
                swapCommit: swapCommit ?? nil
            )

            try await Task.sleep(nanoseconds: 500_000_000)

            return record
        } catch {
            throw error
        }
    }
}
