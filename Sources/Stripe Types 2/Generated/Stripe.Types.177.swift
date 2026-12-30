public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceBillingModeFlexible: Hashable, Sendable, JSON.Coded {
        public var prorationDiscounts: Stripe.SubscriptionsResourceBillingModeFlexible.ProrationDiscounts?

        public init(prorationDiscounts: Stripe.SubscriptionsResourceBillingModeFlexible.ProrationDiscounts? = nil) {
            self.prorationDiscounts = prorationDiscounts
        }
    }
}

extension Stripe.SubscriptionsResourceBillingModeFlexible.ProrationDiscounts {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "included": .included
            case "itemized": .itemized
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .included: "included"
        case .itemized: "itemized"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionsResourceBillingModeFlexible {
    public enum ProrationDiscounts: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case included
        case itemized
        case other(String)
    }
}
