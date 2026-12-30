public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceBillingSchedulesAppliesTo: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.SubscriptionsResourceBillingSchedulesAppliesTo.TypeValue
        public var price: Stripe.Expandable<Stripe.Price>?

        public init(price: Stripe.Expandable<Stripe.Price>? = nil) {
            self.price = price
            self.type = .price
        }

        private init(type: Stripe.SubscriptionsResourceBillingSchedulesAppliesTo.TypeValue, price: Stripe.Expandable<Stripe.Price>?) {
            self.type = type
            self.price = price
        }
    }
}

extension Stripe.SubscriptionsResourceBillingSchedulesAppliesTo.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.SubscriptionsResourceBillingSchedulesAppliesTo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case price
    }
}
