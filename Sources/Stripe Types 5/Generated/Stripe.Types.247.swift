public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPaymentMethodOptionsPix: Hashable, Sendable, JSON.Coded {
        public var expiresAfterSeconds: Int64?
        public var mandateOptions: Stripe.SubscriptionPaymentMethodOptionsMandateOptionsPix?

        public init(expiresAfterSeconds: Int64? = nil, mandateOptions: Stripe.SubscriptionPaymentMethodOptionsMandateOptionsPix? = nil) {
            self.expiresAfterSeconds = expiresAfterSeconds
            self.mandateOptions = mandateOptions
        }
    }
}
