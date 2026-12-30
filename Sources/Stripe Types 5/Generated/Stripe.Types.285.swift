public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourcePauseScheduleBillFor: Hashable, Sendable, JSON.Coded {
        public var outstandingUsageThrough: Stripe.SubscriptionSchedulesResourcePauseScheduleOutstandingUsageThrough
        public var unusedTimeFrom: Stripe.SubscriptionSchedulesResourcePauseScheduleUnusedTimeFrom

        public init(
            outstandingUsageThrough: Stripe.SubscriptionSchedulesResourcePauseScheduleOutstandingUsageThrough,
            unusedTimeFrom: Stripe.SubscriptionSchedulesResourcePauseScheduleUnusedTimeFrom
        ) {
            self.outstandingUsageThrough = outstandingUsageThrough
            self.unusedTimeFrom = unusedTimeFrom
        }
    }
}
