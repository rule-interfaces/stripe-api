public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceTaxCalculationShippingCost: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var amountTax: Int64
        public var taxBehavior: Stripe.TaxProductResourceTaxCalculationShippingCost.TaxBehavior
        public var taxCode: String
        public var shippingRate: String?
        public var taxBreakdown: [Stripe.TaxProductResourceLineItemTaxBreakdown]?

        public init(
            amount: Int64,
            amountTax: Int64,
            taxBehavior: Stripe.TaxProductResourceTaxCalculationShippingCost.TaxBehavior,
            taxCode: String,
            shippingRate: String? = nil,
            taxBreakdown: [Stripe.TaxProductResourceLineItemTaxBreakdown]? = nil
        ) {
            self.amount = amount
            self.amountTax = amountTax
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.shippingRate = shippingRate
            self.taxBreakdown = taxBreakdown
        }
    }
}

extension Stripe.TaxProductResourceTaxCalculationShippingCost.TaxBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclusive": .exclusive
            case "inclusive": .inclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "exclusive"
        case .inclusive: "inclusive"
        case .other(let value): value
        }
    }
}

extension Stripe.TaxProductResourceTaxCalculationShippingCost {
    public enum TaxBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case other(String)
    }
}
