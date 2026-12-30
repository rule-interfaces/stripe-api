public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourcePauseScheduleResume: Hashable, Sendable, JSON.Coded {
        public var resumeAt: Int64
        public var settings: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings
        public var status: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeStatus

        public init(resumeAt: Int64, settings: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings, status: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeStatus) {
            self.resumeAt = resumeAt
            self.settings = settings
            self.status = status
        }
    }
}
