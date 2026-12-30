public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalResourceScheduleUpdateAtPeriodEnd: Hashable, Sendable, JSON.Coded {
        public var conditions: [Stripe.PortalResourceScheduleUpdateAtPeriodEndCondition]

        public init(conditions: [Stripe.PortalResourceScheduleUpdateAtPeriodEndCondition]) {
            self.conditions = conditions
        }
    }
}
