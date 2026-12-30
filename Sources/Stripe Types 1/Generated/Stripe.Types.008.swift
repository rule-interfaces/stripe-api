public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingMeterEventSummary: Hashable, Sendable, JSON.Coded {
        public var aggregatedValue: Double
        public var endTime: Int64
        public var id: String
        public var livemode: Bool
        public var meter: String
        public let object: Stripe.BillingMeterEventSummary.Object
        public var startTime: Int64

        public init(aggregatedValue: Double, endTime: Int64, id: String, livemode: Bool, meter: String, startTime: Int64) {
            self.aggregatedValue = aggregatedValue
            self.endTime = endTime
            self.id = id
            self.livemode = livemode
            self.meter = meter
            self.startTime = startTime
            self.object = .billingMeterEventSummary
        }

        private init(aggregatedValue: Double, endTime: Int64, id: String, livemode: Bool, meter: String, object: Stripe.BillingMeterEventSummary.Object, startTime: Int64) {
            self.aggregatedValue = aggregatedValue
            self.endTime = endTime
            self.id = id
            self.livemode = livemode
            self.meter = meter
            self.object = object
            self.startTime = startTime
        }
    }
}

extension Stripe.BillingMeterEventSummary.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingMeterEventSummary {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingMeterEventSummary = "billing.meter_event_summary"
    }
}
