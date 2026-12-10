//
//  ComAtprotoPersonalspacePolicy.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.PersonalSpace {

    /// The main data model definition for a space policy for personal data.
    ///
    /// - Note: According to the AT Protocol specifications: "Space policy for personal data that only
    /// the space authority and authorized apps can read, such as bookmarks or drafts."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.personalspace.policy`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/personalspace/policy.json
    public struct Policy: Sendable, Codable, Equatable, Hashable {

        public init() {}
    }
}
