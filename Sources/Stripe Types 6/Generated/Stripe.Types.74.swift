public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourcePauseSchedulePause: Hashable, Sendable, JSON.Coded {
        public var pauseAt: Int64
        public var status: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseStatus
        public var settings: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings?

        public init(pauseAt: Int64, status: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseStatus, settings: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings? = nil) {
            self.pauseAt = pauseAt
            self.status = status
            self.settings = settings
        }
    }
}
