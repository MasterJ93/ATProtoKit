//
//  ComAtprotoSpaceCreateRecordMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Creates a record in a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Create a single new record in a space
    /// repo. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.createRecord`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/createRecord.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the repository.
    ///   - collection: The Namespaced Identifier (NSID) of the record collection.
    ///   - recordKey: The record key of the record. Optional.
    ///   - shouldValidate: Indicates whether the record should be validated. Optional.
    ///   - record: The record itself.
    /// - Returns: The URI and CID of the record that was successfully created.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func createSpaceRecord(
        space: String,
        repositoryDID: String,
        collection: String,
        recordKey: String? = nil,
        shouldValidate: Bool? = nil,
        record: UnknownType
    ) async throws -> ComAtprotoLexicon.Space.CreateRecordOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.createRecord") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.Space.CreateRecordRequestBody(
            space: space,
            repositoryDID: repositoryDID,
            collection: collection,
            recordKey: recordKey,
            shouldValidate: shouldValidate,
            record: record
        )

        do {
            let request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .post,
                acceptValue: "application/json",
                contentTypeValue: "application/json",
                requiresAuthorization: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                withEncodingBody: requestBody,
                decodeTo: ComAtprotoLexicon.Space.CreateRecordOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
