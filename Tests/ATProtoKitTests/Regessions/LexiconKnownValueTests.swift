//
//  LexiconKnownValueTests.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-08-23.
//

import Foundation
import Testing
@testable import ATProtoKit

extension RegressionTests {

    @Suite("Lexicon Known Value Tests")
    struct LexiconKnownValueTests {

        @Test("Known raw values create their named cases")
        func knownRawValuesCreateNamedCases() {
            let value =
            AppBskyLexicon.Actor.ContentLabelPreferencesDefinition.Visibility(
                rawValue: "warn"
            )

            #expect(value == .warn)
        }

        @Test("Known string literals create their named cases")
        func knownStringLiteralsCreateNamedCases() {
            let value:
            AppBskyLexicon.Actor.ContentLabelPreferencesDefinition.Visibility =
            "warn"

            #expect(value == .warn)
        }

        @Test("Unknown values remain forward compatible")
        func unknownValuesArePreserved() {
            let value =
            AppBskyLexicon.Actor.ContentLabelPreferencesDefinition.Visibility(
                rawValue: "future-visibility"
            )

            #expect(value == .unknown("future-visibility"))
            #expect(value.rawValue == "future-visibility")
        }

        @Test("Known values round-trip through Codable")
        func knownValuesRoundTrip() throws {
            let data = try JSONEncoder().encode(
                AppBskyLexicon.Actor.ContentLabelPreferencesDefinition.Visibility.warn
            )

            #expect(String(decoding: data, as: UTF8.self) == #""warn""#)

            let decoded = try JSONDecoder().decode(
                AppBskyLexicon.Actor.ContentLabelPreferencesDefinition.Visibility.self,
                from: data
            )

            #expect(decoded == .warn)
        }

        @Test("Age assurance access levels preserve known and unrecognized strings")
        internal func ageAssuranceAccessRoundTrips() throws {
            let data = Data(#"["unknown","none","safe","full","future-access"]"#.utf8)
            let levels = try JSONDecoder().decode([AppBskyLexicon.AgeAssurance.AccessDefinition].self, from: data)

            #expect(levels == [.unknown, .none, .safe, .full, .unknownValue("future-access")])
            #expect(try JSONEncoder().encode(levels) == data)
        }

        @Test("Age assurance statuses preserve known and unrecognized strings")
        internal func ageAssuranceStatusRoundTrips() throws {
            let data = Data(#"["unknown","pending","assured","blocked","future-status"]"#.utf8)
            let statuses = try JSONDecoder().decode([AppBskyLexicon.AgeAssurance.StatusDefinition].self, from: data)

            #expect(statuses == [.unknown, .pending, .assured, .blocked, .unknownValue("future-status")])
            #expect(try JSONEncoder().encode(statuses) == data)
        }

        @Test("Safelink reasons encode as Lexicon strings")
        func safelinkReasonsEncodeAsStrings() throws {
            let data = try JSONEncoder().encode(
                ToolsOzoneLexicon.Safelink.ReasonTypeDefinition.phishing
            )

            #expect(String(decoding: data, as: UTF8.self) == #""phishing""#)
        }
    }
}
