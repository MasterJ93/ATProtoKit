//
//  UpdateGeneratorRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to update a feed generator record to the user account in Bluesky.
    ///
    /// This can be used instead of creating your own method if you wish not to do so.
    ///
    /// When you want to erase a property, add the applicable cases and set them to `nil`.
    ///
    /// - Important: Don't make duplicates of the same case in the array. This method will
    /// only take the first instance; the rest will be discarded automatically.
    ///
    /// - Parameters:
    ///   - generatorURI: The URI of the feed generator.
    ///   - replace: An array of properties where the feed generator record would replace.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func updateGeneratorRecord(
        generatorURI: String,
        replace: [UpdatedGeneratorRecordField]
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        guard let sessionURL = session.pdsURL else {
            throw ATRequestPrepareError.invalidPDS
        }

        if replace.count == 0 {
            throw ATProtoBlueskyError.emptyReplaceArray(message: "The 'replace' argument must contain at least one value.")
        }

        // Check for duplicates.
        var seenIdentifiers = Set<String>()
        var uniqueFields: [UpdatedGeneratorRecordField] = []

        for field in replace {
            // If it reaches the limit, the loop will end early.
            if uniqueFields.count >= 7 { break }

            if !seenIdentifiers.contains(field.identifier) {
                seenIdentifiers.insert(field.identifier)
                uniqueFields.append(field)
            }
        }

        let uri = try ATProtoTools().parseURI(generatorURI)

        guard let record = try await atProtoKitInstance.getRepositoryRecord(
            from: uri.repository,
            collection: uri.collection,
            recordKey: uri.recordKey
        ).value,
              let generator = record.getRecord(ofType: AppBskyLexicon.Feed.GeneratorRecord.self) else {
            throw ATProtoBlueskyError.recordNotFound(message: "Feed generator record (\(generatorURI)) not found.")
        }

        // Make placeholder variables and hold the current record's values into them.
        // These variables will be part of the new record.
        var newFeedDID: String = generator.feedDID
        var newDisplayName: String = generator.displayName
        var newDescription: String? = generator.description
        var newDescriptionFacets: [AppBskyLexicon.RichText.Facet]? = generator.descriptionFacets
        var newAvatarImage: ComAtprotoLexicon.Repository.UploadBlobOutput? = generator.avatarImageBlob
        var newCanAcceptInteractions: Bool? = generator.canAcceptInteractions
        var newLabels: AppBskyLexicon.Feed.GeneratorRecord.LabelsUnion? = generator.labels
        var newContentMode: AppBskyLexicon.Feed.GeneratorRecord.ContentMode? = generator.contentMode

        // Loop through each item of the array.
        for uniqueField in uniqueFields {
            // For each field, replace the values above with the applicable case.
            switch uniqueField {
                case .feedDID(with: let feedDIDField):
                    newFeedDID = feedDIDField
                case .displayName(with: let displayNameField):
                    // Truncate the number of characters to 24.
                    newDisplayName = displayNameField.truncated(toLength: 24)
                case .description(with: let descriptionField):
                    if let descriptionField = descriptionField {
                        let truncatedDescription = descriptionField.truncated(toLength: 300)
                        let facets = await ATFacetParser.parseFacets(from: truncatedDescription, pdsURL: session.pdsURL ?? "https://bsky.social")

                        newDescription = truncatedDescription
                        newDescriptionFacets = facets
                    } else {
                        newDescription = nil
                        newDescriptionFacets = nil
                    }
                case .avatarImage(with: let avatarImageField):
                    // Check if the field is nil. If so, set the avatarImage variable to nil and break out of the case early.
                    if avatarImageField == nil {
                        newAvatarImage = nil

                        break
                    }

                    if let avatarImageField = avatarImageField {
                        let postEmbed = try await uploadImages(
                            [avatarImageField],
                            pdsURL: sessionURL,
                            maxSize: AttachmentLexiconLimit.feedGeneratorAvatar
                        )

                        switch postEmbed {
                            case .images(let imagesDefinition):
                                newAvatarImage = imagesDefinition.images[0].imageBlob
                            default:
                                break
                        }
                    }
                case .canAcceptInteractions(with: let canAcceptInteractionsField):
                    newCanAcceptInteractions = canAcceptInteractionsField
                case .labels(with: let labelsField):
                    // Check if the field is nil. If so, set the labels variable to nil and break out of the case early.
                    if let labelsField {
                        newLabels = .selfLabels(labelsField)
                    } else {
                        newLabels = nil
                    }
                case .contentMode(with: let contentModeField):
                    newContentMode = contentModeField
            }
        }

        let generatorRecord = AppBskyLexicon.Feed.GeneratorRecord(
            feedDID: newFeedDID,
            displayName: newDisplayName,
            description: newDescription,
            descriptionFacets: newDescriptionFacets,
            avatarImageBlob: newAvatarImage,
            canAcceptInteractions: newCanAcceptInteractions,
            labels: newLabels,
            contentMode: newContentMode,
            createdAt: generator.createdAt
        )

        do {
            return try await atProtoKitInstance.putRecord(
                repository: session.sessionDID,
                collection: "app.bsky.feed.generator",
                recordKey: uri.recordKey,
                record: UnknownType.record(generatorRecord)
            )
        } catch {
            throw error
        }
    }

    /// An enumeration for updating the feed generator record.
    public enum UpdatedGeneratorRecordField {

        /// The decentralized identifier (DID) of the feed generator's service.
        ///
        /// - Parameter with: The object to update the record with.
        case feedDID(with: String)

        /// The display name of the feed generator.
        ///
        /// - Parameter with: The object to update the record with.
        case displayName(with: String)

        /// The feed generator's description.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case description(with: String? = nil)

        /// The avatar image of the feed generator.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case avatarImage(with: ATProtoTools.ImageQuery? = nil)

        /// Indicates whether the feed generator can accept interactions.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case canAcceptInteractions(with: Bool? = nil)

        /// An array of labels made by the user.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case labels(with: ComAtprotoLexicon.Label.SelfLabelsDefinition? = nil)

        /// The content mode for the feed generator.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case contentMode(with: AppBskyLexicon.Feed.GeneratorRecord.ContentMode? = nil)

        /// Identifies the field.
        var identifier: String {
            switch self {
                case .feedDID: return "feedDID"
                case .displayName: return "displayName"
                case .description: return "description"
                case .avatarImage: return "avatarImage"
                case .canAcceptInteractions: return "canAcceptInteractions"
                case .labels: return "labels"
                case .contentMode: return "contentMode"
            }
        }
    }
}
