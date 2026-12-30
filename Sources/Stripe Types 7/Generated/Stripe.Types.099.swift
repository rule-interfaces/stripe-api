public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThresholdsResourceUsageAlertFilter: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.ThresholdsResourceUsageAlertFilter.TypeValue
        public var customer: Stripe.Expandable<Stripe.Customer>?

        public init(customer: Stripe.Expandable<Stripe.Customer>? = nil) {
            self.customer = customer
            self.type = .customer
        }

        private init(type: Stripe.ThresholdsResourceUsageAlertFilter.TypeValue, customer: Stripe.Expandable<Stripe.Customer>?) {
            self.type = type
            self.customer = customer
        }
    }
}

extension Stripe.ThresholdsResourceUsageAlertFilter.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.ThresholdsResourceUsageAlertFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customer
    }
}
