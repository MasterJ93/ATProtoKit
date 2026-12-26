//
//  ConsoleDebugger.swift
//  ATProtoKit
//
//  Created by Christopher Jr Riley on 2025-05-28.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

/// A default implementation of the `SessionDebuggable` protocol that logs requests and responses to
/// the console.
///
/// `ConsoleDebugger` is useful for debugging network issues during development.
/// It prints detailed information about outgoing HTTP requests and incoming responses, including:
/// - Redacted XRPC endpoints and HTTP methods
/// - Redacted request and response headers
/// - Redacted request and response bodies (if present)
/// - Response status codes
/// - Any error encountered during the request
///
/// This implementation is designed for debugging only and should not be used in production for
/// persistent logging. Sensitive headers, URL query parameters, and sensitive JSON fields are
/// redacted. Use ``ATProtocolConfiguration/cachedAccessToken()`` and
/// ``AppPasswordCredentialStoring/storedRefreshToken()`` when explicit App Password token
/// inspection is required. To use the debugger, set the logger into ``APIClientService``.
///
/// ```swift
/// let apiClientConfiguration = APIClientConfiguration(logger: ConsoleDebugger())
/// let atProtoKit = await ATProtoKit(
///     sessionConfiguration: config,
///     apiClientConfiguration: apiClientConfiguration
/// )
/// ```
public struct ConsoleDebugger: SessionDebuggable {

    /// Determines how the debugger handles request and response bodies.
    public enum BodyLogging: Sendable {

        /// Omits request and response bodies.
        case disabled

        /// Prints JSON bodies after redacting recognized sensitive values.
        ///
        /// - Important: Custom lexicons may contain sensitive information
        ///   that the debugger doesn't recognize.
        case redacted
    }

    /// The configuration for logging request and response bodies.
    private let bodyLogging: BodyLogging

    /// Initializes an instance of `ConsoleDebugger`.
    ///
    /// - Parameter bodyLogging: Determines how request and response
    ///   bodies are logged. Defaults to ``BodyLogging/disabled``.
    public init(bodyLogging: BodyLogging = .disabled) {
        self.bodyLogging = bodyLogging
    }

    /// Logs an outgoing HTTP request to the console.
    ///
    /// - Parameters:
    ///   - request: The `URLRequest` about to be sent.
    ///   - body: The encoded HTTP body data for the request. Optional.
    public func logRequest(_ request: URLRequest, body: Data?) {
        print("\n--- API REQUEST ---")

        // Omit URL credentials, hosts, and query parameters.
        print("Endpoint: \(LogRedactor.redactedEndpoint(request.url))")

        print("Method: \(request.httpMethod ?? "(nil)")")

        // Display only recognized diagnostic headers.
        let headers = request.allHTTPHeaderFields ?? [:]
        print("Headers: \(Self.diagnosticHeaders(headers))")

        logBody(body)

        print("-------------------\n")
    }

    /// Logs an incoming HTTP response to the console.
    ///
    /// - Parameters:
    ///   - response: The received `URLResponse` object, if any. Optional.
    ///   - data: The raw response data, if any. Optional.
    ///   - error: An `Error` if the request failed. Optional.
    public func logResponse(_ response: URLResponse?, data: Data?, error: Error?) {
        print("\n--- API RESPONSE ---")

        if let httpResponse = response as? HTTPURLResponse {
            print("Status: \(httpResponse.statusCode)")

            // Extract HTTP headers without exposing arbitrary values.
            var headers: [String: String] = [:]

            for (key, value) in httpResponse.allHeaderFields {
                if let name = key as? String,
                   let value = value as? String {
                    headers[name] = value
                }
            }

            print("Headers: \(Self.diagnosticHeaders(headers))")
        }

        logBody(data)

        // Avoid printing descriptions that may include URLs or credentials.
        if let error {
            print("Error type: \(String(describing: type(of: error)))")
        }

        print("--------------------\n")
    }

    /// Logs a body according to the selected configuration.
    ///
    /// - Parameter data: The raw HTTP payload data to log, if available. Optional.
    private func logBody(_ data: Data?) {
        guard let data else {
            return
        }

        switch bodyLogging {
            case .disabled:
                print("Body: <omitted: \(data.count) bytes>")

            case .redacted:
                print("Body: \(LogRedactor.redactedBody(data))")
        }
    }

    /// Selects headers that are useful for diagnosing API requests.
    ///
    /// - Parameter headers: The original HTTP headers to filter and sanitize.
    ///
    /// - Returns: A filtered dictionary containing only safe diagnostic headers and redaction markers.
    private static func diagnosticHeaders(
        _ headers: [String: String]
    ) -> [String: String] {
        let allowedHeaders: Set<String> = [
            "accept",
            "content-type",
            "content-length",
            "content-encoding",
            "accept-ranges",
            "cache-control",
            "date",
            "retry-after",
            "ratelimit-limit",
            "ratelimit-remaining",
            "ratelimit-reset",
            "x-ratelimit-limit",
            "x-ratelimit-remaining",
            "x-ratelimit-reset"
        ]

        let sanitized = LogRedactor.redactedHeaders(headers)

        // Preserve redaction markers so developers can see that
        // authentication headers were present.
        return sanitized.filter { entry in
            allowedHeaders.contains(entry.key.lowercased())
            || entry.value == "<redacted>"
        }
    }
}
