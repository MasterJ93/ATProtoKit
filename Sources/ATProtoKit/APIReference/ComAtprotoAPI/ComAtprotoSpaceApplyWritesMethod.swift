//
//  ComAtprotoSpaceApplyWritesMethod.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Applies a batch of write operations to a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Apply a batch transaction of creates,
    /// updates, and deletes to a space repo. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.applyWrites`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/applyWrites.json
    ///
    /// - Parameters:
    ///   - space: The reference of the space.
    ///   - repositoryDID: The decentralized identifier (DID) of the repository.
    ///   - shouldValidate: Indicates whether the operations should be validated. Optional.
    ///   - writes: An array of write operations.
    /// - Returns: An array of results of the write operations.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func applySpaceWrites(
        space: String,
        repositoryDID: String,
        shouldValidate: Bool? = nil,
        writes: [ComAtprotoLexicon.Space.ApplyWritesRequestBody.WritesUnion]
    ) async throws -> ComAtprotoLexicon.Space.ApplyWritesOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.space.applyWrites") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let requestBody = ComAtprotoLexicon.Space.ApplyWritesRequestBody(
            space: space,
            repositoryDID: repositoryDID,
            shouldValidate: shouldValidate,
            writes: writes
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
                decodeTo: ComAtprotoLexicon.Space.ApplyWritesOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
