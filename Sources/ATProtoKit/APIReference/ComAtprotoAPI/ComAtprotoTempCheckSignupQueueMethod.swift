//
//  ComAtprotoTempCheckSignupQueueMethod.swift
//
//
//  Created by Christopher Jr Riley on 2024-03-17.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Retrieves information about the sign up queue location.
    /// 
    /// - Important: The lexicon associated with this model may be removed at any time.
    /// This may not work.
    ///
    /// - Note: According to the AT Protocol specifications: "Check accounts location in signup queue."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.temp.checkSignupQueue`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/temp/checkSignupQueue.json
    ///
    /// - Returns: Ths status of the future user account's status in the sign up queue, which
    /// includes the activation status, its place in the queue, and an estimated number of minutes
    /// to wait until the user can use the service.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func checkSignupQueue() async throws -> ComAtprotoLexicon.Temp.CheckSignupQueueOutput {
        guard let session = try await self.getUserSession() else {
            throw ATRequestPrepareError.missingActiveSession
        }

        let sessionURL = session.serviceEndpoint.absoluteString

        guard let requestURL = URL(string: "\(sessionURL)/xrpc/com.atproto.temp.checkSignupQueue") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        do {
            let request = apiClientService.createRequest(
                forRequest: requestURL,
                andMethod: .get,
                acceptValue: "application/json",
                contentTypeValue: "application/json",
                requiresAuthorization: true
            )
            let response = try await apiClientService.sendRequest(
                request,
                decodeTo: ComAtprotoLexicon.Temp.CheckSignupQueueOutput.self
            )

            return response
        } catch {
            throw error
        }
    }
}
