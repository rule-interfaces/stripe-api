public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourcePendingUpdate: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Int64
        public var billingCycleAnchor: Int64?
        public var cancelAtPeriodEnd: Bool?
        public var discount: Stripe.Discount?
        public var discounts: [Stripe.Expandable<Stripe.Discount>]?
        public var metadata: [String: String]?
        public var subscriptionItems: [Stripe.SubscriptionItem]?
        public var trialEnd: Int64?
        public var trialFromPlan: Bool?

        public init(
            expiresAt: Int64,
            billingCycleAnchor: Int64? = nil,
            cancelAtPeriodEnd: Bool? = nil,
            discount: Stripe.Discount? = nil,
            discounts: [Stripe.Expandable<Stripe.Discount>]? = nil,
            metadata: [String: String]? = nil,
            subscriptionItems: [Stripe.SubscriptionItem]? = nil,
            trialEnd: Int64? = nil,
            trialFromPlan: Bool? = nil
        ) {
            self.expiresAt = expiresAt
            self.billingCycleAnchor = billingCycleAnchor
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
            self.discount = discount
            self.discounts = discounts
            self.metadata = metadata
            self.subscriptionItems = subscriptionItems
            self.trialEnd = trialEnd
            self.trialFromPlan = trialFromPlan
        }
    }
}
