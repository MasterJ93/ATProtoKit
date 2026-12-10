//
//  ComAtprotoSpaceGetDelegationToken.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Space {

    /// An output model for getting a delegation token for a space.
    ///
    /// - Note: According to the AT Protocol specifications: "Get a delegation token for a space, to
    /// exchange with the space host for a space credential. Requires auth, implemented by PDS."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.space.getDelegationToken`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/space/getDelegationToken.json
    public struct GetDelegationTokenOutput: Sendable, Codable {

        /// The delegation token.
        public let token: String
    }
}
