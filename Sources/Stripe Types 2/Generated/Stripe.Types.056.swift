public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceBillingCycleAnchorConfig: Hashable, Sendable, JSON.Coded {
        public var dayOfMonth: Int64
        public var hour: Int64?
        public var minute: Int64?
        public var month: Int64?
        public var second: Int64?

        public init(dayOfMonth: Int64, hour: Int64? = nil, minute: Int64? = nil, month: Int64? = nil, second: Int64? = nil) {
            self.dayOfMonth = dayOfMonth
            self.hour = hour
            self.minute = minute
            self.month = month
            self.second = second
        }
    }
}
