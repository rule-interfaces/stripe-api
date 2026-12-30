public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceBillingSchedules: Hashable, Sendable, JSON.Coded {
        public var billUntil: Stripe.SubscriptionsResourceBillingSchedulesBillUntil
        public var key: String
        public var appliesTo: [Stripe.SubscriptionsResourceBillingSchedulesAppliesTo]?

        public init(billUntil: Stripe.SubscriptionsResourceBillingSchedulesBillUntil, key: String, appliesTo: [Stripe.SubscriptionsResourceBillingSchedulesAppliesTo]? = nil) {
            self.billUntil = billUntil
            self.key = key
            self.appliesTo = appliesTo
        }
    }
}
