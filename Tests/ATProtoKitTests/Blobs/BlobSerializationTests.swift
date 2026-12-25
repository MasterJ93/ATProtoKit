//
//  BlobSerializationTests.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-24.
//

import Foundation
import Testing
@testable import ATProtoKit

@Suite("ATBlob serialization")
struct BlobSerializationTests {

    @Test("Reject an empty CID when encoding incomplete metadata")
    func rejectEmptyCIDEncoding() {
        // Construct an incomplete blob with an invalid CID.
        let blob = ATBlob(cid: "", data: Data([0x01]))

        // Encoding must reject the invalid identifier.
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(blob)
        }
    }

    @Test("Reject an empty CID when decoding incomplete metadata")
    func rejectEmptyCIDDecoding() {
        // Reproduce the original serialized representation.
        let json = """
        {
            "cid": "",
            "data": "AQ=="
        }
        """

        // Decoding must reject the invalid identifier.
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ATBlob<Data>.self, from: Data(json.utf8)
            )
        }
    }
}
