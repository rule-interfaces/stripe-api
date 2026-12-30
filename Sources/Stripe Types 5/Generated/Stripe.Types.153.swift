public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourcePausedStatusDetailsPublic: Hashable, Sendable, JSON.Coded {
        public var subscription: Stripe.SubscriptionsResourcePausedStatusDetailsSubscription
        public var transitionedAt: Int64
        public let type: Stripe.SubscriptionsResourcePausedStatusDetailsPublic.TypeValue

        public init(subscription: Stripe.SubscriptionsResourcePausedStatusDetailsSubscription, transitionedAt: Int64) {
            self.subscription = subscription
            self.transitionedAt = transitionedAt
            self.type = .subscription
        }

        private init(subscription: Stripe.SubscriptionsResourcePausedStatusDetailsSubscription, transitionedAt: Int64, type: Stripe.SubscriptionsResourcePausedStatusDetailsPublic.TypeValue) {
            self.subscription = subscription
            self.transitionedAt = transitionedAt
            self.type = type
        }
    }
}

extension Stripe.SubscriptionsResourcePausedStatusDetailsPublic.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.SubscriptionsResourcePausedStatusDetailsPublic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscription
    }
}
