public import IETF_RFC_9110

extension Stripe {
    @frozen public struct Version: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Stripe.Version {

    // SOURCE: Tests/Fixtures/openapi.json, info.version: the version whose requests and replies the generated types are.
    public static let described = Self(rawValue: "2026-12-16.endive")
}

extension Stripe.Version: CustomStringConvertible {
    public var description: String { rawValue }
}

extension Stripe.Version {

    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Stripe-Version") }
}
