//
//  ComAtprotoSpacePutRecordMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Writes a record in a space repository, creating or updating it as needed.
    ///
    /// - Note: According to the AT Protocol specifications: "Write a record in a space repo,
    /// creating or updating it as needed. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.putRecord`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/putRecord.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the repository.
    ///   - collection: The Namespaced Identifier (NSID) of the record collection.
    ///   - recordKey: The record key of the record.
    ///   - shouldValidate: Indicates whether the record should be validated. Optional.
    ///   - record: The record itself.
    /// - Returns: The URI and CID of the record that was successfully written.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func putSpaceRecord(
        space: String,
        repositoryDID: String,
        collection: String,
        recordKey: String,
        shouldValidate: Bool? = nil,
        record: UnknownType
    ) async throws -> ComAtprotoLexicon.Space.PutRecordOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.putRecord") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.Space.PutRecordRequestBody(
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
                decodeTo: ComAtprotoLexicon.Space.PutRecordOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
