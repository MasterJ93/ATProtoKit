//
//  ComAtprotoRepoUploadBlob.swift
//
//
//  Created by Christopher Jr Riley on 2024-05-20.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

extension ComAtprotoLexicon.Repository {

    /// An output model for uplloading a blob.
    public struct UploadBlobOutput: Sendable, Codable, Equatable, Hashable {

        /// The uploaded blob.
        public let blob: BlobMetadata

        public init(blob: BlobMetadata) {
            self.blob = blob
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)

            self.blob = try container.decode(BlobMetadata.self, forKey: .blob)
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)

            try container.encode(self.blob, forKey: .blob)
        }

        enum CodingKeys: CodingKey {
            case blob
        }
    }
}
