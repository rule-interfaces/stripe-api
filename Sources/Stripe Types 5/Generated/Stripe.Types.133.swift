public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFlowsFlowSubscriptionUpdateConfirm: Hashable, Sendable, JSON.Coded {
        public var items: [Stripe.PortalFlowsSubscriptionUpdateConfirmItem]
        public var subscription: String
        public var discounts: [Stripe.PortalFlowsSubscriptionUpdateConfirmDiscount]?

        public init(items: [Stripe.PortalFlowsSubscriptionUpdateConfirmItem], subscription: String, discounts: [Stripe.PortalFlowsSubscriptionUpdateConfirmDiscount]? = nil) {
            self.items = items
            self.subscription = subscription
            self.discounts = discounts
        }
    }
}
