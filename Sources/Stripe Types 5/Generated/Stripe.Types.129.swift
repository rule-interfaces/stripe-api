public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalSubscriptionPause: Hashable, Sendable, JSON.Coded {
        public var duration: Stripe.PortalSubscriptionPauseDuration
        public var enabled: Bool

        public init(duration: Stripe.PortalSubscriptionPauseDuration, enabled: Bool) {
            self.duration = duration
            self.enabled = enabled
        }
    }
}
