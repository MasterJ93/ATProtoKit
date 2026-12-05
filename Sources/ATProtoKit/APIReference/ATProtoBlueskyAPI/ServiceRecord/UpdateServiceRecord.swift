//
//  UpdateServiceRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to update a labeler service record to the user account in Bluesky.
    ///
    /// This can be used instead of creating your own method if you wish not to do so.
    ///
    /// When you want to erase a property, add the applicable cases and set them to `nil`.
    ///
    /// - Important: Don't make duplicates of the same case in the array. This method will
    /// only take the first instance; the rest will be discarded automatically.
    ///
    /// - Parameter replace: An array of properties where the labeler service record
    /// would replace.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func updateServiceRecord(
        replace: [UpdatedServiceRecordField]
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        if replace.count == 0 {
            throw ATProtoBlueskyError.emptyReplaceArray(message: "The 'replace' argument must contain at least one value.")
        }

        // Check for duplicates.
        var seenIdentifiers = Set<String>()
        var uniqueFields: [UpdatedServiceRecordField] = []

        for field in replace {
            // If it reaches the limit, the loop will end early.
            if uniqueFields.count >= 5 { break }

            if !seenIdentifiers.contains(field.identifier) {
                seenIdentifiers.insert(field.identifier)
                uniqueFields.append(field)
            }
        }

        guard let record = try await atProtoKitInstance.getRepositoryRecord(
            from: session.sessionDID,
            collection: "app.bsky.labeler.service",
            recordKey: "self"
        ).value,
              let service = record.getRecord(ofType: AppBskyLexicon.Labeler.ServiceRecord.self) else {
            throw ATProtoBlueskyError.recordNotFound(message: "Labeler service record not found.")
        }

        // Make placeholder variables and hold the current record's values into them.
        // These variables will be part of the new record.
        var newPolicies: AppBskyLexicon.Labeler.LabelerPolicies = service.policies
        var newLabels: AppBskyLexicon.Labeler.ServiceRecord.LabelsUnion? = service.labels
        var newReasonTypes: [ComAtprotoLexicon.Moderation.ReasonTypeDefinition]? = service.reasonTypes
        var newSubjectTypes: [ComAtprotoLexicon.Moderation.SubjectTypeDefinition]? = service.subjectTypes
        var newSubjectCollections: [String]? = service.subjectCollections

        // Loop through each item of the array.
        for uniqueField in uniqueFields {
            // For each field, replace the values above with the applicable case.
            switch uniqueField {
                case .policies(with: let policiesField):
                    newPolicies = policiesField
                case .labels(with: let labelsField):
                    // Check if the field is nil. If so, set the labels variable to nil and break out of the case early.
                    if let labelsField {
                        newLabels = .selfLabels(labelsField)
                    } else {
                        newLabels = nil
                    }
                case .reasonTypes(with: let reasonTypesField):
                    newReasonTypes = reasonTypesField
                case .subjectTypes(with: let subjectTypesField):
                    newSubjectTypes = subjectTypesField
                case .subjectCollections(with: let subjectCollectionsField):
                    newSubjectCollections = subjectCollectionsField
            }
        }

        let serviceRecord = AppBskyLexicon.Labeler.ServiceRecord(
            policies: newPolicies,
            labels: newLabels,
            createdAt: service.createdAt,
            reasonTypes: newReasonTypes,
            subjectTypes: newSubjectTypes,
            subjectCollections: newSubjectCollections
        )

        do {
            return try await atProtoKitInstance.putRecord(
                repository: session.sessionDID,
                collection: "app.bsky.labeler.service",
                recordKey: "self",
                record: UnknownType.record(serviceRecord)
            )
        } catch {
            throw error
        }
    }

    /// An enumeration for updating the labeler service record.
    public enum UpdatedServiceRecordField {

        /// The policies the labeler service adheres to.
        ///
        /// - Parameter with: The object to update the record with.
        case policies(with: AppBskyLexicon.Labeler.LabelerPolicies)

        /// An array of labels made by the user.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case labels(with: ComAtprotoLexicon.Label.SelfLabelsDefinition? = nil)

        /// An array of report reason codes that the labeler service is authorized to review and
        /// take action on.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case reasonTypes(with: [ComAtprotoLexicon.Moderation.ReasonTypeDefinition]? = nil)

        /// An array of the types of subjects the labeler service accepts reports on.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case subjectTypes(with: [ComAtprotoLexicon.Moderation.SubjectTypeDefinition]? = nil)

        /// An array of Namespaced Identifiers (NSIDs) for records that can be reported to the
        /// labeler service.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case subjectCollections(with: [String]? = nil)

        /// Identifies the field.
        var identifier: String {
            switch self {
                case .policies: return "policies"
                case .labels: return "labels"
                case .reasonTypes: return "reasonTypes"
                case .subjectTypes: return "subjectTypes"
                case .subjectCollections: return "subjectCollections"
            }
        }
    }
}
