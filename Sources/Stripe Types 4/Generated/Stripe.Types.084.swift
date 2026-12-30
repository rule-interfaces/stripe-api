public import Coder
public import Decimal
public import JSON
import JSON_Decimal
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrencyOption: Hashable, Sendable, JSON.Coded {
        public var customUnitAmount: Stripe.CustomUnitAmount?
        public var taxBehavior: Stripe.CurrencyOption.TaxBehavior?
        public var tiers: [Stripe.PriceTier]?
        public var unitAmount: Int64?
        public var unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>?

        public init(
            customUnitAmount: Stripe.CustomUnitAmount? = nil,
            taxBehavior: Stripe.CurrencyOption.TaxBehavior? = nil,
            tiers: [Stripe.PriceTier]? = nil,
            unitAmount: Int64? = nil,
            unitAmountDecimal: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil
        ) {
            self.customUnitAmount = customUnitAmount
            self.taxBehavior = taxBehavior
            self.tiers = tiers
            self.unitAmount = unitAmount
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension Stripe.CurrencyOption.TaxBehavior {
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

extension Stripe.CurrencyOption {
    public enum TaxBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case unspecified
        case other(String)
    }
}
