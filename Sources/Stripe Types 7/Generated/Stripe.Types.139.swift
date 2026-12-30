public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceFailedInvoiceFinalization: Hashable, Sendable, JSON.Coded {
        public var failedAt: Int64
        public var invoice: Stripe.Expandable<Stripe.Invoice>

        public init(failedAt: Int64, invoice: Stripe.Expandable<Stripe.Invoice>) {
            self.failedAt = failedAt
            self.invoice = invoice
        }
    }
}
