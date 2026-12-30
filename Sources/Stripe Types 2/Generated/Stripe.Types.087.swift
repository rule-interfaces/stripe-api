public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceTaxTransactionShippingCost: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var amountTax: Int64
        public var taxBehavior: Stripe.TaxProductResourceTaxTransactionShippingCost.TaxBehavior
        public var taxCode: String
        public var shippingRate: String?

        public init(amount: Int64, amountTax: Int64, taxBehavior: Stripe.TaxProductResourceTaxTransactionShippingCost.TaxBehavior, taxCode: String, shippingRate: String? = nil) {
            self.amount = amount
            self.amountTax = amountTax
            self.taxBehavior = taxBehavior
            self.taxCode = taxCode
            self.shippingRate = shippingRate
        }
    }
}

extension Stripe.TaxProductResourceTaxTransactionShippingCost.TaxBehavior {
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

extension Stripe.TaxProductResourceTaxTransactionShippingCost {
    public enum TaxBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case other(String)
    }
}
