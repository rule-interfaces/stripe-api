public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsPayto: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.InvoiceMandateOptionsPayto?

        public init(mandateOptions: Stripe.InvoiceMandateOptionsPayto? = nil) {
            self.mandateOptions = mandateOptions
        }
    }
}
