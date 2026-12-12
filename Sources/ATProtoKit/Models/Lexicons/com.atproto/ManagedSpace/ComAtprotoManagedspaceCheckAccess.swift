//
//  ComAtprotoManagedspaceCheckAccess.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.ManagedSpace {

    /// An output model for checking an account's access to a managed space.
    ///
    /// - Note: According to the AT Protocol specifications: "Check an account's read and write access
    /// to a managed space. Called by the space host, implemented by the space's managing app.
    /// Requires service auth."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.managedspace.checkAccess`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/managedspace/checkAccess.json
    public struct CheckAccessOutput: Sendable, Codable {

        /// Indicates whether the account can read the space.
        public let canRead: Bool

        /// Indicates whether the account can write to the space.
        public let canWrite: Bool

        enum CodingKeys: String, CodingKey {
            case canRead = "read"
            case canWrite = "write"
        }
    }
}
