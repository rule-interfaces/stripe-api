public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionScheduleCurrentPhase: Hashable, Sendable, JSON.Coded {
        public var endDate: Int64
        public var startDate: Int64

        public init(endDate: Int64, startDate: Int64) {
            self.endDate = endDate
            self.startDate = startDate
        }
    }
}
