//
//  ToolsOzoneInboxUpdateSeen.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ToolsOzoneLexicon.Inbox {

    /// A request body model for marking sections of the moderation inbox as seen.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.updateSeen`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/updateSeen.json
    public struct UpdateSeenRequestBody: Sendable, Codable {

        /// An array of sections to mark as seen.
        public let sections: [Section]

        /// The date and time up to which the sections are marked as seen. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Mark each requested section read
        /// up to this instant. Defaults to server time and is clamped to server time when in the
        /// future. Newer existing watermarks are preserved independently for each section."
        public let seenAt: Date?

        public init(sections: [Section], seenAt: Date? = nil) {
            self.sections = sections
            self.seenAt = seenAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.sections = try container.decode([Section].self, forKey: .sections)
            self.seenAt = try container.decodeDateIfPresent(forKey: .seenAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.sections, forKey: .sections)
            try container.encodeDateIfPresent(self.seenAt, forKey: .seenAt)
        }

        enum CodingKeys: CodingKey {
            case sections
            case seenAt
        }
    }

    /// An output model for marking sections of the moderation inbox as seen.
    ///
    /// - SeeAlso: This is based on the [`tools.ozone.inbox.updateSeen`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/tools/ozone/inbox/updateSeen.json
    public struct UpdateSeenOutput: Sendable, Codable {

        /// The earliest resulting date and time the requested sections were marked as seen.
        ///
        /// - Note: According to the AT Protocol specifications: "The earliest resulting watermark
        /// across the requested sections, in UTC. Every requested section is read through this
        /// instant; individual sections may already have newer watermarks."
        public let seenAt: Date

        public init(seenAt: Date) {
            self.seenAt = seenAt
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.seenAt = try container.decodeDate(forKey: .seenAt)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encodeDate(self.seenAt, forKey: .seenAt)
        }

        enum CodingKeys: CodingKey {
            case seenAt
        }
    }
}
