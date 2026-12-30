public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCreditGrantsResourceBalanceCreditsApplicationInvoiceVoided: Hashable, Sendable, JSON.Coded {
        public var invoice: Stripe.Expandable<Stripe.Invoice>
        public var invoiceLineItem: String

        public init(invoice: Stripe.Expandable<Stripe.Invoice>, invoiceLineItem: String) {
            self.invoice = invoice
            self.invoiceLineItem = invoiceLineItem
        }
    }
}
