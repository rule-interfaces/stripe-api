public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingLinesParentsInvoiceLineItemInvoiceItemParent: Hashable, Sendable, JSON.Coded {
        public var invoiceItem: String
        public var proration: Bool
        public var prorationDetails: Stripe.BillingBillResourceInvoicingLinesCommonProrationDetails?
        public var subscription: String?

        public init(invoiceItem: String, proration: Bool, prorationDetails: Stripe.BillingBillResourceInvoicingLinesCommonProrationDetails? = nil, subscription: String? = nil) {
            self.invoiceItem = invoiceItem
            self.proration = proration
            self.prorationDetails = prorationDetails
            self.subscription = subscription
        }
    }
}
