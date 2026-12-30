public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerTax: Hashable, Sendable, JSON.Coded {
        public var automaticTax: Stripe.CustomerTax.AutomaticTax
        public var ipAddress: String?
        public var location: Stripe.CustomerTaxLocation?
        public var provider: Stripe.CustomerTax.Provider?

        public init(automaticTax: Stripe.CustomerTax.AutomaticTax, ipAddress: String? = nil, location: Stripe.CustomerTaxLocation? = nil, provider: Stripe.CustomerTax.Provider? = nil) {
            self.automaticTax = automaticTax
            self.ipAddress = ipAddress
            self.location = location
            self.provider = provider
        }
    }
}

extension Stripe.CustomerTax.AutomaticTax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "not_collecting": .notCollecting
            case "supported": .supported
            case "unrecognized_location": .unrecognizedLocation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .notCollecting: "not_collecting"
        case .supported: "supported"
        case .unrecognizedLocation: "unrecognized_location"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerTax.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anrok": .anrok
            case "avalara": .avalara
            case "sphere": .sphere
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anrok: "anrok"
        case .avalara: "avalara"
        case .sphere: "sphere"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerTax {
    public enum AutomaticTax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case notCollecting
        case supported
        case unrecognizedLocation
        case other(String)
    }
}

extension Stripe.CustomerTax {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anrok
        case avalara
        case sphere
        case stripe
        case other(String)
    }
}
