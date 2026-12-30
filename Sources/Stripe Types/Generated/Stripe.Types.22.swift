public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionInvoiceCreation: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var invoiceData: Stripe.PaymentPagesCheckoutSessionInvoiceSettings

        public init(enabled: Bool, invoiceData: Stripe.PaymentPagesCheckoutSessionInvoiceSettings) {
            self.enabled = enabled
            self.invoiceData = invoiceData
        }
    }
}
