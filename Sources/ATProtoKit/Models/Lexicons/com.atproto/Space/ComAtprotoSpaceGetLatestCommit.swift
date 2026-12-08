//
//  ComAtprotoSpaceGetLatestCommit.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// An output model for getting the current commit of a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Get the current commit of a space repo.
    /// Responses are authenticated with a MAC. Requires auth as the repo's account or with a space
    /// credential; implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.getLatestCommit`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/getLatestCommit.json
    public struct GetLatestCommitOutput: Sendable, Codable {

        /// The current commit of the space repository.
        public let commit: CommitDefinition
    }
}
