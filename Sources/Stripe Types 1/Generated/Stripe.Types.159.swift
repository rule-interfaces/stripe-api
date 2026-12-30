public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoiceItemParentsInvoiceItemSubscriptionParent: Hashable, Sendable, JSON.Coded {
        public var subscription: String
        public var subscriptionItem: String?

        public init(subscription: String, subscriptionItem: String? = nil) {
            self.subscription = subscription
            self.subscriptionItem = subscriptionItem
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingParentsInvoiceQuoteParent: Hashable, Sendable, JSON.Coded {
        public var quote: String

        public init(quote: String) {
            self.quote = quote
        }
    }
}
