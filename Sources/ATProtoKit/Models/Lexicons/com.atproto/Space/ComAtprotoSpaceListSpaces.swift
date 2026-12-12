//
//  ComAtprotoSpaceListSpaces.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// The main data model definition for listing the spaces of the user account.
    ///
    /// - Note: According to the AT Protocol specifications: "List spaces that the authenticated
    /// account has written to or is the authority for. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listSpaces`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listSpaces.json
    public struct ListSpaces: Sendable, Codable {

        /// A data model definition for a view of a space.
        ///
        /// - SeeAlso: This is based on the [`com.atproto.space.listSpaces`][github] lexicon.
        ///
        /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listSpaces.json
        public struct SpaceView: Sendable, Codable {

            /// The reference of the space.
            public let space: String

            /// The current revision of the user account's repository in the space. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "The current revision of the
            /// account's repo in the space, if it has one."
            public let repositoryRevision: String?

            /// The current commit data of the user account's repository in the space. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "The current commit data of the
            /// account's repo in the space, if it has one."
            public let data: Data?

            /// The current revision of the space. Optional.
            ///
            /// - Note: According to the AT Protocol specifications: "The current revision of the
            /// space. Only included if the account is the space's authority."
            public let spaceRevision: String?

            public init(space: String, repositoryRevision: String? = nil, data: Data? = nil, spaceRevision: String? = nil) {
                self.space = space
                self.repositoryRevision = repositoryRevision
                self.data = data
                self.spaceRevision = spaceRevision
            }

            public init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: CodingKeys.self)

                self.space = try container.decode(String.self, forKey: .space)
                self.repositoryRevision = try container.decodeIfPresent(String.self, forKey: .repositoryRevision)
                self.data = try container.decodeBytesIfPresent(forKey: .data)
                self.spaceRevision = try container.decodeIfPresent(String.self, forKey: .spaceRevision)
            }

            public func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)

                try container.encode(self.space, forKey: .space)
                try container.encodeIfPresent(self.repositoryRevision, forKey: .repositoryRevision)
                try container.encodeBytesIfPresent(self.data, forKey: .data)
                try container.encodeIfPresent(self.spaceRevision, forKey: .spaceRevision)
            }

            enum CodingKeys: String, CodingKey {
                case space
                case repositoryRevision = "repoRev"
                case data
                case spaceRevision = "spaceRev"
            }
        }
    }

    /// An output model for listing the spaces of the user account.
    ///
    /// - Note: According to the AT Protocol specifications: "List spaces that the authenticated
    /// account has written to or is the authority for. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listSpaces`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listSpaces.json
    public struct ListSpacesOutput: Sendable, Codable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of spaces.
        public let spaces: [ListSpaces.SpaceView]
    }
}
