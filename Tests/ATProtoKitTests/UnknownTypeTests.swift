//
//  UnknownTypeTests.swift
//  ATProtoKitTests
//
//  Created by Christopher Jr Riley on 2026-08-20.
//

import Foundation
import Testing
@testable import ATProtoKit

@Suite("UnknownType Tests")
struct UnknownTypeTests {

    @Test("Known Bluesky record survives a persistence round trip")
    func knownBlueskyRecordSurvivesPersistenceRoundTrip() throws {
        let sourceData = Data(
            #"""
            [
              {
                "post": {
                  "uri": "at://did:plc:example/app.bsky.feed.post/example",
                  "cid": "bafyreiexample",
                  "author": {
                    "did": "did:plc:example",
                    "handle": "example.test"
                  },
                  "record": {
                    "$type": "app.bsky.feed.post",
                    "text": "I am the storm that is coming...",
                    "createdAt": "2026-08-20T12:00:00.000Z"
                  },
                  "indexedAt": "2026-08-20T12:00:01.000Z"
                }
              }
            ]
            """#.utf8
        )

        let originalFeed = try JSONDecoder.atProtoBluesky().decode(
            [AppBskyLexicon.Feed.FeedViewPostDefinition].self,
            from: sourceData
        )
        let originalPost = try #require(
            originalFeed.first?.post.record.getRecord(
                ofType: AppBskyLexicon.Feed.PostRecord.self
            )
        )
        #expect(originalPost.text == "I am the storm that is coming...")

        let cachedData = try JSONEncoder().encode(originalFeed)
        let restoredFeed = try JSONDecoder.atProtoBluesky().decode(
            [AppBskyLexicon.Feed.FeedViewPostDefinition].self,
            from: cachedData
        )
        let restoredPost = try #require(
            restoredFeed.first?.post.record.getRecord(
                ofType: AppBskyLexicon.Feed.PostRecord.self
            )
        )
        #expect(restoredPost.text == "I am the storm that is coming...")
    }

    @Test("Plain JSONDecoder preserves an unregistered record as unknown")
    func plainJSONDecoderPreservesUnregisteredRecordAsUnknown() throws {
        let sourceData = Data(
            #"""
            {
              "$type": "app.bsky.feed.post",
              "text": "The storm has arrived.",
              "createdAt": "2026-08-20T12:00:00.000Z"
            }
            """#.utf8
        )

        let value = try JSONDecoder().decode(UnknownType.self, from: sourceData)
        #expect(value.getRecord(ofType: AppBskyLexicon.Feed.PostRecord.self) == nil)
    }

    @Test("Unknown dictionary encodes as a JSON object and round trips")
    func unknownDictionaryRoundTripsAsJSONObject() throws {
        let original = UnknownType.unknown([
            "$type": .string("com.example.record"),
            "text": .string("Hello, storm!!"),
            "count": .int(42),
            "enabled": .bool(true),
            "nested": .dictionary([
                "value": .string("Nested storm")
            ]),
            "items": .array([
                .string("one"),
                .string("two"),
                .int(3)
            ])
        ])

        let encodedData = try JSONEncoder().encode(original)
        let encodedObject = try JSONDecoder().decode(
            [String: CodableValue].self,
            from: encodedData
        )
        let decoded = try JSONDecoder().decode(UnknownType.self, from: encodedData)

        #expect(encodedObject["$type"] == .string("com.example.record"))
        #expect(decoded == original)
    }
}
