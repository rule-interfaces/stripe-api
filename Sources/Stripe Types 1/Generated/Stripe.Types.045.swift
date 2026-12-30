public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingMeterResourceBillingMeterStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var deactivatedAt: Int64?

        public init(deactivatedAt: Int64? = nil) {
            self.deactivatedAt = deactivatedAt
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingMeterResourceBillingMeterValue: Hashable, Sendable, JSON.Coded {
        public var eventPayloadKey: String

        public init(eventPayloadKey: String) {
            self.eventPayloadKey = eventPayloadKey
        }
    }
}
