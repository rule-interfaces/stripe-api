public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPaymentMethodOptionsUpi: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.InvoicePaymentMethodOptionsMandateOptionsUpi?

        public init(mandateOptions: Stripe.InvoicePaymentMethodOptionsMandateOptionsUpi? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}
