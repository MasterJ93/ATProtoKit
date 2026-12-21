//
//  ToolsOzoneSignatureFindRelatedAccounts.swift
//
//
//  Created by Christopher Jr Riley on 2024-10-24.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Signature {

    /// A definition model for getting user accounts that match threat signatures with the root
    /// user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Get accounts that share some matching
    /// threat signatures with the root account."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.signature.findRelatedAccounts`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/signature/findRelatedAccounts.json
    public struct FindRelatedAccounts: Sendable, Codable {

        /// A definition model for a related account.
        public struct RelatedAccount: Sendable, Codable {

            /// The view of the related user account.
            public let account: ComAtprotoLexicon.Admin.AccountViewDefinition

            /// An array of similarities. Optional.
            public let similarities: [ToolsOzoneLexicon.Signature.SignatureDetailDefinition]?
        }
    }

    /// An output model for getting user accounts that match threat signatures with the root
    /// user account.
    ///
    /// - Note: According to the AT Protocol specifications: "Get accounts that share some matching
    /// threat signatures with the root account."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.signature.findRelatedAccounts`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/signature/findRelatedAccounts.json
    public struct FindRelatedAccountsOutput: Sendable, Codable {

        /// The mark used to indicate the starting point for the next set of results. Optional.
        public let cursor: String?

        /// An array of user accounts that match the threat signature with the root user account.
        public let accounts: [ToolsOzoneLexicon.Signature.FindRelatedAccounts.RelatedAccount]
    }
}
