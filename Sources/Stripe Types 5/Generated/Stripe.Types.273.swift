public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionScheduleAddInvoiceItemPeriod: Hashable, Sendable, JSON.Coded {
        public var end: Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodEnd
        public var start: Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodStart

        public init(end: Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodEnd, start: Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodStart) {
            self.end = end
            self.start = start
        }
    }
}
