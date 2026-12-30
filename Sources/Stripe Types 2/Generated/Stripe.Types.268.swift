public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceJurisdiction: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var displayName: String
        public var level: Stripe.TaxProductResourceJurisdiction.Level
        public var state: String?

        public init(country: String, displayName: String, level: Stripe.TaxProductResourceJurisdiction.Level, state: String? = nil) {
            self.country = country
            self.displayName = displayName
            self.level = level
            self.state = state
        }
    }
}

extension Stripe.TaxProductResourceJurisdiction.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "city": .city
            case "country": .country
            case "county": .county
            case "district": .district
            case "state": .state
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .city: "city"
        case .country: "country"
        case .county: "county"
        case .district: "district"
        case .state: "state"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductResourceJurisdiction {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case city
        case country
        case county
        case district
        case state
        case other(String)
    }
}
