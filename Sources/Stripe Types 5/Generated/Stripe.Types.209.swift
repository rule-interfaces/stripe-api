public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentPaymentMethodOptionsUpi: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.PaymentMethodOptionsMandateOptionsUpi?

        public init(mandateOptions: Stripe.PaymentMethodOptionsMandateOptionsUpi? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}
