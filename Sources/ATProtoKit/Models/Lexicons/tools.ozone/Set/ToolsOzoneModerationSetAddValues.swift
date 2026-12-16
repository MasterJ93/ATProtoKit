//
//  ToolsOzoneModerationSetAddValues.swift
//
//  Created by Christopher Jr Riley on 2024-10-19.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Set {

    /// A request body model for adding values to a specific set as an administrator.
    ///
    /// - Note: According to the AT Protocol specifications: "Add values to a specific set.
    /// Attempting to add values to a set that does not exist will result in an error."
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.set.addValues`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/set/addValues.json
    public struct AddValuesRequestBody: Sendable, Codable {

        /// The name of the set.
        public let name: String

        /// An array of values. Limited to 100 items.
        public let values: [String]

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.name, forKey: .name)
            try container.truncatedEncode(self.values, forKey: .values, upToArrayLength: 1_000)
        }

        enum CodingKeys: CodingKey {
            case name
            case values
        }
    }
}
