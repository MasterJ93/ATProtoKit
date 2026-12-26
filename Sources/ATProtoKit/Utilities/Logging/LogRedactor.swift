//
//  LogRedactor.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2026-12-24.
//


import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

/// Removes sensitive information from diagnostic output.
public enum LogRedactor {

    /// The replacement value for sensitive information.
    private static let replacement: CodableValue = "<redacted>"

    /// The string placeholder used to replace sensitive HTTP header values.
    private static let headerReplacement = "<redacted>"

    /// HTTP header names whose values shouldn't appear in diagnostic output.
    private static let sensitiveHeaders: Set<String> = [
        "authorization",
        "dpop",
        "cookie",
        "set-cookie",
        "proxy-authorization"
    ]

    /// JSON properties whose values shouldn't appear in diagnostic output.
    private static let sensitiveProperties: Set<String> = [
        "password",
        "apppassword",
        "accessjwt",
        "refreshjwt",
        "accesstoken",
        "refreshtoken",
        "idtoken",
        "token",
        "authorization",
        "email",
        "emailauthfactor",
        "authfactortoken",
        "code",
        "codeverifier",
        "clientsecret",
        "secret",
        "privatekey",
        "recoverykey",
        "invitecode",
        "phone",
        "phonenumber",
        "text",
        "message",
        "description"
    ]

    /// Normalizes property names across common naming conventions.
    ///
    /// - Parameter name: The JSON property name to normalize.
    /// - Returns: A lowercased property name with underscores and hyphens removed.
    private static func normalized(_ name: String) -> String {
        name.lowercased()
            .replacingOccurrences(of: "_", with: "")
            .replacingOccurrences(of: "-", with: "")
    }

    /// Removes sensitive values from nested JSON objects and arrays.
    ///
    /// - Parameter value: The decoded JSON value to inspect and sanitize.
    /// - Returns: A sanitized ``CodableValue`` with sensitive property values replaced.
    private static func redact(_ value: CodableValue) -> CodableValue {
        switch value {
            case .dictionary(let dictionary):
                var result: [String: CodableValue] = [:]
                result.reserveCapacity(dictionary.count)

                for (key, nestedValue) in dictionary {
                    if sensitiveProperties.contains(normalized(key)) {
                        result[key] = replacement
                    } else {
                        result[key] = redact(nestedValue)
                    }
                }

                return .dictionary(result)

            case .array(let elements):
                return .array(elements.map(redact))

            case .bool, .int, .double, .string, .null:
                return value
        }
    }

    /// Returns headers with security-sensitive values replaced for diagnostic output.
    ///
    /// - Parameter headers: The original HTTP headers.
    /// - Returns: A copy of the HTTP headers safe to print in diagnostic logs.
    public static func redactedHeaders(_ headers: [String: String]) -> [String: String] {
        headers.reduce(into: [:]) { result, entry in
            result[entry.key] = sensitiveHeaders.contains(entry.key.lowercased()) ? headerReplacement : entry.value
        }
    }

    /// Returns sanitized JSON suitable for diagnostic output.
    ///
    /// - Parameter data: The raw HTTP payload data to sanitize.
    /// - Returns: A pretty-printed JSON string with sensitive values redacted, or an omission placeholder if the payload exceeds 64 KiB or isn't valid JSON.
    public static func redactedBody(_ data: Data) -> String {
        guard data.count <= 65_536 else {
            return "<body omitted: exceeds 64 KiB>"
        }

        do {
            let decoded = try JSONDecoder().decode(CodableValue.self, from: data)
            let sanitized = redact(decoded)

            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
            let encoded = try encoder.encode(sanitized)

            return String(decoding: encoded, as: UTF8.self)
        } catch {
            return "<body omitted: unsupported format>"
        }
    }

    /// Returns an XRPC method name without URL credentials or query values.
    ///
    /// - Parameter url: The request URL to extract and sanitize the endpoint from. Optional.
    /// - Returns: The validated XRPC NSID method name, or `"<endpoint omitted>"` if the URL isn't a valid XRPC endpoint.
    public static func redactedEndpoint(_ url: URL?) -> String {
        guard let url,
              url.pathComponents.count == 3,
              url.pathComponents[1] == "xrpc" else {
            return "<endpoint omitted>"
        }

        let method = url.lastPathComponent
        let allowedCharacters = CharacterSet(
            charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.-"
        )

        guard !method.isEmpty,
              method.utf8.count <= 317,
              method.unicodeScalars.allSatisfy({ allowedCharacters.contains($0) }) else {
            return "<endpoint omitted>"
        }

        return method
    }
}
