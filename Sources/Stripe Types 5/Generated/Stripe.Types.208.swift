public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentPaymentMethodOptionsSepaDebit: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsSepaDebit?

        public init(mandateOptions: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsSepaDebit? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}
