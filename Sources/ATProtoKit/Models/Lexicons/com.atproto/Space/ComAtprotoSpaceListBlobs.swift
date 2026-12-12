//
//  ComAtprotoSpaceListBlobs.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// An output model for listing the blob CIDs referenced by records in a space repository.
    ///
    /// - Note: According to the AT Protocol specifications: "List blob CIDs referenced by records in
    /// a space repo. Requires auth as the repo's account or with a space credential; implemented
    /// by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.listBlobs`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/listBlobs.json
    public struct ListBlobsOutput: Sendable, Codable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of CIDs of the blobs.
        public let cids: [String]
    }
}
