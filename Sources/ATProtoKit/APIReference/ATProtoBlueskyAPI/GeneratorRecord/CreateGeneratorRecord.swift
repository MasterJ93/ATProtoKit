//
//  CreateGeneratorRecord.swift
//
//
//  Created by Christopher Jr Riley on 2024-06-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to create a feed generator record to the user account in Bluesky.
    ///
    /// This can be used instead of creating your own method if you wish not to do so.
    ///
    /// A feed generator record declares the existence of a feed generator and contains metadata
    /// about it. The `feedDID` must point to the service that hosts the feed generator.
    ///
    /// ```swift
    /// do {
    ///     let generatorResult = try await atProtoBluesky.createGeneratorRecord(
    ///         named: "Book Authors",
    ///         feedDID: "did:web:feeds.example.com",
    ///         description: "Posts from authors of books.",
    ///         recordKey: "book-authors"
    ///     )
    ///
    ///     print(generatorResult)
    /// } catch {
    ///     throw error
    /// }
    /// ```
    ///
    /// - Note: Display names can be up to 24 characters long. \
    /// \
    /// Descriptions can be up to 300 characters long. \
    /// \
    /// Avatar images can be either .jpg or .png and can be up to 1 MB large.
    ///
    /// - Parameters:
    ///   - displayName: The display name of the feed generator.
    ///   - feedDID: The decentralized identifier (DID) of the feed generator's service.
    ///   - description: The feed generator's description. Optional. Defaults to `nil`.
    ///   - avatarImage: The avatar image of the feed generator. Optional. Defaults to `nil`.
    ///   - canAcceptInteractions: Indicates whether the feed generator can accept interactions.
    ///   Optional. Defaults to `nil`.
    ///   - labels: An array of labels made by the user. Optional. Defaults to `nil`.
    ///   - contentMode: The content mode for the feed generator. Optional. Defaults to `nil`.
    ///   - creationDate: The date of the feed generator record. Defaults to `Date.now`.
    ///   - recordKey: The record key of the collection. Optional. Defaults to `nil`.
    ///   - shouldValidate: Indicates whether the record should be validated. Optional.
    ///   Defaults to `true`.
    ///   - swapCommit: Swaps out an operation based on the CID. Optional. Defaults to `nil`.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func createGeneratorRecord(
        named displayName: String,
        feedDID: String,
        description: String? = nil,
        avatarImage: ATProtoTools.ImageQuery? = nil,
        canAcceptInteractions: Bool? = nil,
        labels: ComAtprotoLexicon.Label.SelfLabelsDefinition? = nil,
        contentMode: AppBskyLexicon.Feed.GeneratorRecord.ContentMode? = nil,
        creationDate: Date = Date(),
        recordKey: String? = nil,
        shouldValidate: Bool? = true,
        swapCommit: String? = nil
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        guard let sessionURL = session.pdsURL else {
            throw ATRequestPrepareError.invalidPDS
        }

        // displayName
        // Truncate the number of characters to 24.
        let displayNameText = displayName.truncated(toLength: 24)

        // description and descriptionFacets
        var descriptionText: String? = nil
        var descriptionFacets: [AppBskyLexicon.RichText.Facet]? = nil

        if let description = description {
            // Truncate the number of characters to 300.
            let truncatedDescriptionText = description.truncated(toLength: 300)
            descriptionText = truncatedDescriptionText

            let facets = await ATFacetParser.parseFacets(from: truncatedDescriptionText, pdsURL: session.pdsURL ?? "https://bsky.social")
            descriptionFacets = facets
        }

        // avatarImage
        var avatarImageBlob: ComAtprotoLexicon.Repository.UploadBlobOutput? = nil
        if let avatarImage = avatarImage {
            let postEmbed = try await uploadImages(
                [avatarImage],
                pdsURL: sessionURL,
                maxSize: AttachmentLexiconLimit.feedGeneratorAvatar
            )

            switch postEmbed {
                case .images(let imagesDefinition):
                    let avatarImageContainer = imagesDefinition
                    avatarImageBlob = avatarImageContainer.images[0].imageBlob
                default:
                    break
            }
        }

        // labels
        var selfLabels: AppBskyLexicon.Feed.GeneratorRecord.LabelsUnion? = nil
        if let labels = labels {
            selfLabels = .selfLabels(labels)
        }

        let generatorRecord = AppBskyLexicon.Feed.GeneratorRecord(
            feedDID: feedDID,
            displayName: displayNameText,
            description: descriptionText,
            descriptionFacets: descriptionFacets,
            avatarImageBlob: avatarImageBlob,
            canAcceptInteractions: canAcceptInteractions,
            labels: selfLabels,
            contentMode: contentMode,
            createdAt: creationDate
        )

        do {
            let record = try await atProtoKitInstance.createRecord(
                repositoryDID: session.sessionDID,
                collection: "app.bsky.feed.generator",
                recordKey: recordKey ?? nil,
                shouldValidate: shouldValidate,
                record: UnknownType.record(generatorRecord),
                swapCommit: swapCommit ?? nil
            )

            try await Task.sleep(nanoseconds: 500_000_000)

            return record
        } catch {
            throw error
        }
    }
}
