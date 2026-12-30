public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourcePauseSchedule: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var pause: Stripe.SubscriptionSchedulesResourcePauseSchedulePause
        public var resume: Stripe.SubscriptionSchedulesResourcePauseScheduleResume?

        public init(key: String, pause: Stripe.SubscriptionSchedulesResourcePauseSchedulePause, resume: Stripe.SubscriptionSchedulesResourcePauseScheduleResume? = nil) {
            self.key = key
            self.pause = pause
            self.resume = resume
        }
    }
}
