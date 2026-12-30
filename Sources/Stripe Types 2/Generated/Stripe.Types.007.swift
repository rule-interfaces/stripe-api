public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2BillingMeterEvent: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventName: String
        public var identifier: String
        public var livemode: Bool
        public let object: Stripe.V2BillingMeterEvent.Object
        public var payload: [String: String]
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventName: String,
            identifier: String,
            livemode: Bool,
            payload: [String: String],
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.created = created
            self.eventName = eventName
            self.identifier = identifier
            self.livemode = livemode
            self.payload = payload
            self.timestamp = timestamp
            self.object = .v2BillingMeterEvent
        }

        private init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventName: String,
            identifier: String,
            livemode: Bool,
            object: Stripe.V2BillingMeterEvent.Object,
            payload: [String: String],
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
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

extension Stripe.V2BillingMeterEvent.Object {
    public var description: String { rawValue }
}

extension Stripe.V2BillingMeterEvent {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2BillingMeterEvent = "v2.billing.meter_event"
    }
}
