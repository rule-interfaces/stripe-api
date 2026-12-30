public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingRateCurrencyOption: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var taxBehavior: Stripe.ShippingRateCurrencyOption.TaxBehavior

        public init(amount: Int64, taxBehavior: Stripe.ShippingRateCurrencyOption.TaxBehavior) {
            self.amount = amount
            self.taxBehavior = taxBehavior
        }
    }
}

extension Stripe.ShippingRateCurrencyOption.TaxBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclusive": .exclusive
            case "inclusive": .inclusive
            case "unspecified": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "exclusive"
        case .inclusive: "inclusive"
        case .unspecified: "unspecified"
        case .other(let value): value
        }
    }
}

extension Stripe.ShippingRateCurrencyOption {
    public enum TaxBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
        case other(String)
    }
}
