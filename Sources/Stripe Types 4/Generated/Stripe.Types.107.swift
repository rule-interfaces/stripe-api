public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSettingsResourceSettlementTiming: Hashable, Sendable, JSON.Coded {
        public var delayDays: Int64
        public var delayDaysOverride: Int64?
        public var startOfDay: Stripe.BalanceSettingsResourceStartOfDay?

        public init(delayDays: Int64, delayDaysOverride: Int64? = nil, startOfDay: Stripe.BalanceSettingsResourceStartOfDay? = nil) {
            self.delayDays = delayDays
            self.delayDaysOverride = delayDaysOverride
            self.startOfDay = startOfDay
        }
    }
}
