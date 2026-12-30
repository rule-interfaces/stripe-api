public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4
public import Stripe_Types_7

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThresholdsResourceUsageThresholdConfig: Hashable, Sendable, JSON.Coded {
        public var gte: Int64
        public var meter: Stripe.Expandable<Stripe.BillingMeter>
        public let recurrence: Stripe.ThresholdsResourceUsageThresholdConfig.Recurrence
        public var filters: [Stripe.ThresholdsResourceUsageAlertFilter]?

        public init(gte: Int64, meter: Stripe.Expandable<Stripe.BillingMeter>, filters: [Stripe.ThresholdsResourceUsageAlertFilter]? = nil) {
            self.gte = gte
            self.meter = meter
            self.filters = filters
            self.recurrence = .oneTime
        }

        private init(
            gte: Int64,
            meter: Stripe.Expandable<Stripe.BillingMeter>,
            recurrence: Stripe.ThresholdsResourceUsageThresholdConfig.Recurrence,
            filters: [Stripe.ThresholdsResourceUsageAlertFilter]?
        ) {
            self.gte = gte
            self.meter = meter
            self.recurrence = recurrence
            self.filters = filters
        }
    }
}

extension Stripe.ThresholdsResourceUsageThresholdConfig.Recurrence {
    public var description: String { rawValue }
}

extension Stripe.ThresholdsResourceUsageThresholdConfig {
    public enum Recurrence: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oneTime = "one_time"
    }
}
