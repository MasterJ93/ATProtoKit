//
//  ComAtprotoLabelRecord.swift
//  ATProtoKit
//
//  Created by Keisuke Chinone on 2026-12-08.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Label {

    /// A record model for a label published in the labeler's repository.
    ///
    /// - Note: According to the AT Protocol specifications: "Metadata tag on an atproto resource (eg,
    /// repo or record), published as a record in the labeler's repository. Currently ONLY intended
    /// to be used in atproto space repos, not the public broadcast repository. For public data,
    /// continue to use signed label objects. This guidance may be updated in the future."
    ///
    /// - SeeAlso: This is based on the [`com.atproto.label.record`][github] lexicon.
    ///
    /// [github]: https://github.com/bluesky-social/atproto/blob/main/lexicons/com/atproto/label/record.json
    public struct LabelRecord: ATRecordProtocol, Sendable {

        /// The identifier of the lexicon.
        ///
        /// - Warning: The value must not change.
        public static let type: String = "com.atproto.label.record"

        /// The URI of the resource the label applies to.
        ///
        /// - Note: According to the AT Protocol specifications: "URI of the record, repository
        /// (account), or other resource that this label applies to. Currently only intended for use
        /// in the context of atproto spaces."
        public let uri: String

        /// The CID hash of the resource the label applies to. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Optionally, CID specifying the
        /// specific version of 'uri' resource this label applies to."
        public let cid: String?

        /// The name of the label.
        ///
        /// - Note: According to the AT Protocol specifications: "The short string name of the value
        /// or type of this label."
        ///
        /// - Important: Current maximum length is 128 characters.
        public let name: String

        /// The date and time the label was created.
        ///
        /// - Note: According to the AT Protocol specifications: "Timestamp when this label
        /// was created."
        public let timestamp: Date

        /// The date and time the label expires on. Optional.
        ///
        /// - Note: According to the AT Protocol specifications: "Timestamp at which this label
        /// expires (no longer applies)."
        public let expiresOn: Date?

        public init(uri: String, cid: String? = nil, name: String, timestamp: Date, expiresOn: Date? = nil) {
            self.uri = uri
            self.cid = cid
            self.name = name
            self.timestamp = timestamp
            self.expiresOn = expiresOn
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.uri = try container.decode(String.self, forKey: .uri)
            self.cid = try container.decodeIfPresent(String.self, forKey: .cid)
            self.name = try container.decode(String.self, forKey: .name)
            self.timestamp = try container.decodeDate(forKey: .timestamp)
            self.expiresOn = try container.decodeDateIfPresent(forKey: .expiresOn)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(Self.type, forKey: .type)
            try container.encode(self.uri, forKey: .uri)
            try container.encodeIfPresent(self.cid, forKey: .cid)
            try container.truncatedEncode(self.name, forKey: .name, upToCharacterLength: 128)
            try container.encodeDate(self.timestamp, forKey: .timestamp)
            try container.encodeDateIfPresent(self.expiresOn, forKey: .expiresOn)
        }

        enum CodingKeys: String, CodingKey {
            case type = "$type"
            case uri
            case cid
            case name = "val"
            case timestamp = "cts"
            case expiresOn = "exp"
        }
    }
}
