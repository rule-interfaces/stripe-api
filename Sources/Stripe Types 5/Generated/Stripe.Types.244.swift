public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPaymentMethodOptionsBlik: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.SubscriptionPaymentMethodOptionsMandateOptionsBlik?

        public init(mandateOptions: Stripe.SubscriptionPaymentMethodOptionsMandateOptionsBlik? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}
