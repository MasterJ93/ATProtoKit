//
//  UpdatePostRecord.swift
//
//
//  Created by Christopher Jr Riley on 2024-06-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to update a post record to the user account in Bluesky.
    ///
    /// This can be used instead of creating your own method if you wish not to do so.
    ///
    /// When you want to erase a property, add the applicable cases and set them to `nil`.
    ///
    /// - Important: Don't make duplicates of the same case in the array. This method will
    /// only take the first instance; the rest will be discarded automatically.
    ///
    /// - Note: The reply reference and the creation date of the current record are carried over.
    ///
    /// - Parameters:
    ///   - postURI: The URI of the post.
    ///   - replace: An array of properties where the post record would replace.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func updatePostRecord(
        postURI: String,
        replace: [UpdatedPostRecordField]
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
        var uniqueFields: [UpdatedPostRecordField] = []

        for field in replace {
            // If it reaches the limit, the loop will end early.
            if uniqueFields.count >= 6 { break }

            if !seenIdentifiers.contains(field.identifier) {
                seenIdentifiers.insert(field.identifier)
                uniqueFields.append(field)
            }
        }

        let uri = try ATProtoTools().parseURI(postURI)

        guard let record = try await atProtoKitInstance.getRepositoryRecord(
            from: uri.repository,
            collection: uri.collection,
            recordKey: uri.recordKey
        ).value,
              let post = record.getRecord(ofType: AppBskyLexicon.Feed.PostRecord.self) else {
            throw ATProtoBlueskyError.recordNotFound(message: "Post record (\(postURI)) not found.")
        }

        // Make placeholder variables and hold the current record's values into them.
        // These variables will be part of the new record.
        var newText: String = post.text
        var newFacets: [AppBskyLexicon.RichText.Facet]? = post.facets
        var newEmbed: AppBskyLexicon.Feed.PostRecord.EmbedUnion? = post.embed
        var newLanguages: [String]? = post.languages
        var newLabels: AppBskyLexicon.Feed.PostRecord.LabelsUnion? = post.labels
        var newTags: [String]? = post.tags
        var newTopic: AppBskyLexicon.Feed.PostRecord.Topic? = post.topic

        // Loop through each item of the array.
        for uniqueField in uniqueFields {
            // For each field, replace the values above with the applicable case.
            switch uniqueField {
                case .text(with: let textField):
                    var facets = await ATFacetParser.parseFacets(from: textField, pdsURL: session.pdsURL ?? "https://bsky.social")

                    // Replace hyperlinks in text and update their facet ranges
                    let (resolvedText, updatedLinkFacets) = ATFacetParser.truncateAndReplaceLinks(in: textField)

                    // If we have any new URLs that have been updated, modify their facets to their new size
                    for (url, start, end) in updatedLinkFacets {
                        do {
                            let updatedFacet = try await ATFacetParser.createInlineLink(url: url, start: start, end: end)

                            // Remove any existing link facet with the same URL
                            facets.removeAll {
                                $0.features.contains(where: {
                                    if case .link(let linkFeature) = $0 {
                                        return linkFeature.uri == url.absoluteString
                                    }
                                    return false
                                })
                            }

                            facets.append(updatedFacet)
                        } catch {
                            print("Failed to create updated inline link facet: \(error)")
                        }
                    }

                    // Truncate the number of characters to 300.
                    newText = resolvedText.truncated(toLength: 300)
                    newFacets = facets
                case .embed(with: let embedField):
                    // Check if the field is nil. If so, set the embed variable to nil and break out of the case early.
                    guard let embedField = embedField else {
                        newEmbed = nil

                        break
                    }

                    do {
                        switch embedField {
                            case .images(let images):
                                newEmbed = try await uploadImages(
                                    images,
                                    pdsURL: sessionURL
                                )
                            case .gallery(let images):
                                newEmbed = try await uploadGallery(
                                    images,
                                    pdsURL: sessionURL
                                )
                            case .external(let url, let title, let description, let thumbnailImageURL, let associatedRefs):
                                newEmbed = await buildExternalEmbed(
                                    from: url,
                                    title: title,
                                    description: description,
                                    thumbnailImageURL: thumbnailImageURL,
                                    associatedRefs: associatedRefs,
                                    session: session
                                )
                            case .record(let record):
                                newEmbed = try await addQuotePostToEmbed(record)
                            case .recordWithMedia(let record, let media):
                                let recordWithMediaDefinition = AppBskyLexicon.Embed.RecordWithMediaDefinition(
                                    record: record,
                                    media: media
                                )

                                newEmbed = .recordWithMedia(recordWithMediaDefinition)
                            case .video(let video, let captions, let altText, let aspectRatio):
                                newEmbed = try await buildVideo(
                                    video,
                                    with: captions,
                                    altText: altText,
                                    aspectRatio: aspectRatio,
                                    pdsURL: sessionURL
                                )
                        }
                    } catch {
                        throw error
                    }
                case .locales(with: let localesField):
                    if #available(macOS 13, iOS 16, tvOS 16, watchOS 9, *) {
                        newLanguages = localesField.isEmpty ? nil : localesField.compactMap {
                            $0.language.languageCode?.identifier
                        }
                    } else {
                        newLanguages = localesField.isEmpty ? nil : localesField.compactMap { $0.languageCode }
                    }
                case .labels(with: let labelsField):
                    // Check if the field is nil. If so, set the labels variable to nil and break out of the case early.
                    if let labelsField {
                        newLabels = .selfLabels(labelsField)
                    } else {
                        newLabels = nil
                    }
                case .tags(with: let tagsField):
                    newTags = tagsField
                case .topic(with: let topicField):
                    newTopic = topicField.map { AppBskyLexicon.Feed.PostRecord.Topic(value: $0) }
            }
        }

        let postRecord = AppBskyLexicon.Feed.PostRecord(
            text: newText,
            facets: newFacets,
            reply: post.reply,
            embed: newEmbed,
            languages: newLanguages,
            labels: newLabels,
            tags: newTags,
            topic: newTopic,
            createdAt: post.createdAt
        )

        do {
            return try await atProtoKitInstance.putRecord(
                repository: session.sessionDID,
                collection: "app.bsky.feed.post",
                recordKey: uri.recordKey,
                record: UnknownType.record(postRecord)
            )
        } catch {
            throw error
        }
    }

    /// An enumeration for updating the post record.
    public enum UpdatedPostRecordField {

        /// The text that's directly displayed in the post record.
        ///
        /// The facets are regenerated from the new text.
        ///
        /// - Parameter with: The object to update the record with.
        case text(with: String)

        /// The embed container attached to the post record.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case embed(with: EmbedIdentifier? = nil)

        /// The languages the text is written in.
        ///
        /// - Parameter with: The object to update the record with. Defaults to an empty array.
        case locales(with: [Locale] = [])

        /// An array of labels made by the user.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case labels(with: ComAtprotoLexicon.Label.SelfLabelsDefinition? = nil)

        /// An array of tags for the post record.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case tags(with: [String]? = nil)

        /// The author-selected topic of the post record.
        ///
        /// - Parameter with: The object to update the record with. Optional. Defaults to `nil`.
        case topic(with: String? = nil)

        /// Identifies the field.
        var identifier: String {
            switch self {
                case .text: return "text"
                case .embed: return "embed"
                case .locales: return "locales"
                case .labels: return "labels"
                case .tags: return "tags"
                case .topic: return "topic"
            }
        }
    }
}
