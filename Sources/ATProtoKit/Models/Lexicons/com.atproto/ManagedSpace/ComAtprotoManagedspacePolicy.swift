//
//  ComAtprotoManagedspacePolicy.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.ManagedSpace {

    /// The main data model definition for a space policy that delegates access decisions to an
    /// external app.
    ///
    /// - Note: According to the AT Protocol specifications: "Space policy that delegates access
    /// decisions to an external app through checkAccess."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.managedspace.policy`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/managedspace/policy.json
    public struct Policy: Sendable, Codable, Equatable, Hashable {

        /// The reference of the managing app.
        ///
        /// - Note: According to the AT Protocol specifications: "The `did#serviceId` reference of the
        /// managing app."
        public let managingApp: String

        /// Indicates whether the policy should be published in the space. Optional. Defaults to `false`.
        ///
        /// - Note: According to the AT Protocol specifications: "Publish the policy as a
        /// com.atproto.space.policy record in the space."
        public let shouldPublishPolicy: Bool?

        public init(managingApp: String, shouldPublishPolicy: Bool? = nil) {
            self.managingApp = managingApp
            self.shouldPublishPolicy = shouldPublishPolicy
        }

        enum CodingKeys: String, CodingKey {
            case managingApp
            case shouldPublishPolicy = "publishPolicy"
        }
    }
}
