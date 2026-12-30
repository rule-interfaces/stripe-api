public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingMeterEvent: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var eventName: String
        public var identifier: String
        public var livemode: Bool
        public let object: Stripe.BillingMeterEvent.Object
        public var payload: [String: String]
        public var timestamp: Int64

        public init(created: Int64, eventName: String, identifier: String, livemode: Bool, payload: [String: String], timestamp: Int64) {
            self.created = created
            self.eventName = eventName
            self.identifier = identifier
            self.livemode = livemode
            self.payload = payload
            self.timestamp = timestamp
            self.object = .billingMeterEvent
        }

        private init(created: Int64, eventName: String, identifier: String, livemode: Bool, object: Stripe.BillingMeterEvent.Object, payload: [String: String], timestamp: Int64) {
            self.created = created
            self.eventName = eventName
            self.identifier = identifier
            self.livemode = livemode
            self.object = object
            self.payload = payload
            self.timestamp = timestamp
        }
    }
}

extension Stripe.BillingMeterEvent.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingMeterEvent {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingMeterEvent = "billing.meter_event"
    }
}
