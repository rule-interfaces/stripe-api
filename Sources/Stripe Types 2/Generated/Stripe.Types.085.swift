public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceTaxSettingsDefaults: Hashable, Sendable, JSON.Coded {
        public var provider: Stripe.TaxProductResourceTaxSettingsDefaults.Provider?
        public var taxBehavior: Stripe.TaxProductResourceTaxSettingsDefaults.TaxBehavior?
        public var taxCode: String?

        public init(provider: Stripe.TaxProductResourceTaxSettingsDefaults.Provider? = nil, taxBehavior: Stripe.TaxProductResourceTaxSettingsDefaults.TaxBehavior? = nil, taxCode: String? = nil) {
            self.provider = provider
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
        }
    }
}

extension Stripe.TaxProductResourceTaxSettingsDefaults.Provider {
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

extension Stripe.TaxProductResourceTaxSettingsDefaults.TaxBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclusive": .exclusive
            case "inclusive": .inclusive
            case "inferred_by_currency": .inferredByCurrency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "exclusive"
        case .inclusive: "inclusive"
        case .inferredByCurrency: "inferred_by_currency"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductResourceTaxSettingsDefaults {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anrok
        case avalara
        case sphere
        case stripe
        case other(String)
    }
}

extension Stripe.TaxProductResourceTaxSettingsDefaults {
    public enum TaxBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case inferredByCurrency
        case other(String)
    }
}
