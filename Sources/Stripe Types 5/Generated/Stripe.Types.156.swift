public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingLinesParentsInvoiceLineItemSubscriptionItemParent: Hashable, Sendable, JSON.Coded {
        public var proration: Bool
        public var subscriptionItem: String
        public var invoiceItem: String?
        public var prorationDetails: Stripe.BillingBillResourceInvoicingLinesCommonProrationDetails?
        public var subscription: String?

        public init(
            proration: Bool,
            subscriptionItem: String,
            invoiceItem: String? = nil,
            prorationDetails: Stripe.BillingBillResourceInvoicingLinesCommonProrationDetails? = nil,
            subscription: String? = nil
        ) {
            self.proration = proration
            self.subscriptionItem = subscriptionItem
            self.invoiceItem = invoiceItem
            self.prorationDetails = prorationDetails
            self.subscription = subscription
        }
    }
}
