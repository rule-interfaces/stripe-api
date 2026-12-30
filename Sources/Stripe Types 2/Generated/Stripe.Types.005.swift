public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2BillingMeterEventAdjustment: Hashable, Sendable, JSON.Coded {
        public var cancel: Stripe.V2BillingMeterEventAdjustment.Cancel
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventName: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2BillingMeterEventAdjustment.Object
        public var status: Stripe.V2BillingMeterEventAdjustment.Status
        public let type: Stripe.V2BillingMeterEventAdjustment.TypeValue

        public init(
            cancel: Stripe.V2BillingMeterEventAdjustment.Cancel,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventName: String,
            id: String,
            livemode: Bool,
            status: Stripe.V2BillingMeterEventAdjustment.Status
        ) {
            self.cancel = cancel
            self.created = created
            self.eventName = eventName
            self.id = id
            self.livemode = livemode
            self.status = status
            self.object = .v2BillingMeterEventAdjustment
            self.type = .cancel
        }

        private init(
            cancel: Stripe.V2BillingMeterEventAdjustment.Cancel,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventName: String,
            id: String,
            livemode: Bool,
            object: Stripe.V2BillingMeterEventAdjustment.Object,
            status: Stripe.V2BillingMeterEventAdjustment.Status,
            type: Stripe.V2BillingMeterEventAdjustment.TypeValue
        ) {
            self.cancel = cancel
            self.created = created
            self.eventName = eventName
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.type = type
        }
    }
}

extension Stripe.V2BillingMeterEventAdjustment.Object {
    public var description: String { rawValue }
}

extension Stripe.V2BillingMeterEventAdjustment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.V2BillingMeterEventAdjustment.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.V2BillingMeterEventAdjustment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var identifier: String

        public init(identifier: String) {
            self.identifier = identifier
        }
    }
}

extension Stripe.V2BillingMeterEventAdjustment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2BillingMeterEventAdjustment = "v2.billing.meter_event_adjustment"
    }
}

extension Stripe.V2BillingMeterEventAdjustment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case pending
        case other(String)
    }
}

extension Stripe.V2BillingMeterEventAdjustment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancel
    }
}
