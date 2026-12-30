public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentPaymentMethodOptionsBlik: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsBlik?

        public init(mandateOptions: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsBlik? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}
