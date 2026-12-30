public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesResourceFromInvoice: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var invoice: Stripe.Expandable<Stripe.Invoice>

        public init(action: String, invoice: Stripe.Expandable<Stripe.Invoice>) {
            self.action = action
            self.invoice = invoice
        }
    }
}
