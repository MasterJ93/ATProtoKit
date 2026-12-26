//
//  AppBskyActorGetProfileMethod.swift
//
//
//  Created by Christopher Jr Riley on 2024-02-18.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ATProtoKit {

    /// Gets a detailed profile of a user.
    ///
    /// If detailed information is needed, make sure that the instance of `ATProtoKit` is authenticated.
    /// If it's not authenticated, then the details will be more limited.
    ///
    /// - Note: If your Personal Data Server's (PDS) URL is something other than
    /// `https://bsky.social` and you're not using authentication, be sure to change it if the
    /// normal URL isn't used for unauthenticated API calls.\
    /// \
    /// If you need profiles of several users, it's best to use ``getProfiles(for:)`` instead.
    ///
    /// - Note: According to the AT Protocol specifications: "Get detailed profile view of an
    /// actor. Does not require auth, but contains relevant metadata with auth."
    ///
    /// - SeeAlso: This is based on the [`app.bsky.actor.getProfile`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/bsky/blob/main/lexicons/app/bsky/actor/getProfile.json
    ///
    /// - Parameters:
    ///   - actor: The handle or decentralized identifier (DID) of the user's account.
    ///   - labelersValue: The `atproto-accept-labelers` header value, containing the labeler
    ///   services whose labels should be applied to the response. Optional.
    /// - Returns: A detailed profile view of the specified user account.
    ///
    /// - Throws: An ``ATProtoError``-conforming error type, depending on the issue. Go to
    /// ``ATAPIError`` and ``ATRequestPrepareError`` for more details.
    public func getProfile(
        for actor: String,
        labelersValue: String? = nil
    ) async throws -> AppBskyLexicon.Actor.ProfileViewDetailedDefinition {
        let session = try await self.getUserSession()
        let requiresAuthorization = session != nil

        let sessionURL = session?.serviceEndpoint.absoluteString ?? self.pdsURL
        guard let requestURL = URL(string: sessionURL)?
            .appendingURLPathComponent("xrpc")
            .appendingURLPathComponent("app.bsky.actor.getProfile") else {
            throw ATRequestPrepareError.invalidRequestURL
        }

        let queryItems = [
            ("actor", actor)
        ]

        let queryURL: URL

        do {
            queryURL = try apiClientService.setQueryItems(
                for: requestURL,
                with: queryItems
            )

            let request = apiClientService.createRequest(
                forRequest: queryURL,
                andMethod: .get,
                contentTypeValue: nil,
                requiresAuthorization: requiresAuthorization,
                labelersValue: labelersValue
            )
            let result = try await apiClientService.sendRequest(
                request,
                decodeTo: AppBskyLexicon.Actor.ProfileViewDetailedDefinition.self
            )

            return result
        } catch {
            throw error
        }
    }
}
