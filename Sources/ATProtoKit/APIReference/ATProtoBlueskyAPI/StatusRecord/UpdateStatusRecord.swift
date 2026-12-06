//
//  UpdateStatusRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-01.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoBluesky {

    /// A convenience method to update a status record to the user account in Bluesky.
    ///
    /// This can be used instead of creating your own method if you wish not to do so.
    ///
    /// The creation date of the current record is carried over, so `durationMinutes` is still
    /// counted from when the status started.
    ///
    /// - Parameters:
    ///   - status: The status of the user account.
    ///   - embed: The embedded content related to the status. Optional.
    ///   - durationMinutes: The amount of time the status has lasted in minutes. Optional.
    /// - Returns: A strong reference, which contains the newly-created record's URI and CID hash.
    public func updateStatusRecord(
        _ status: AppBskyLexicon.Actor.StatusRecord.Status,
        embed: AppBskyLexicon.Embed.ExternalDefinition? = nil,
        durationMinutes: Int? = nil
    ) async throws -> ComAtprotoLexicon.Repository.StrongReference {
        guard let session = try await atProtoKitInstance.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        guard let record = try await atProtoKitInstance.getRepositoryRecord(
            from: session.sessionDID,
            collection: "app.bsky.actor.status",
            recordKey: "self"
        ).value,
              let currentStatus = record.getRecord(ofType: AppBskyLexicon.Actor.StatusRecord.self) else {
            throw ATProtoBlueskyError.recordNotFound(message: "Status record not found.")
        }

        var resolvedEmbed: AppBskyLexicon.Actor.StatusRecord.EmbedUnion? = nil

        if let embed = embed {
            resolvedEmbed = .externalView(embed)
        }

        let statusRecord = AppBskyLexicon.Actor.StatusRecord(
            status: status,
            embed: resolvedEmbed,
            durationMinutes: durationMinutes,
            createdAt: currentStatus.createdAt
        )

        do {
            return try await atProtoKitInstance.putRecord(
                repository: session.sessionDID,
                collection: "app.bsky.actor.status",
                recordKey: "self",
                record: UnknownType.record(statusRecord)
            )
        } catch {
            throw error
        }
    }
}
