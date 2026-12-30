public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingParentsInvoiceSubscriptionParent: Hashable, Sendable, JSON.Coded {
        public var subscription: Stripe.Expandable<Stripe.Subscription>
        public var metadata: [String: String]?
        public var subscriptionProrationDate: Int64?

        public init(subscription: Stripe.Expandable<Stripe.Subscription>, metadata: [String: String]? = nil, subscriptionProrationDate: Int64? = nil) {
            self.subscription = subscription
            self.metadata = metadata
            self.subscriptionProrationDate = subscriptionProrationDate
        }
    }
}
