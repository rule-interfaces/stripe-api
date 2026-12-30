public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingMeterEventAdjustment: Hashable, Sendable, JSON.Coded {
        public var eventName: String
        public var livemode: Bool
        public let object: Stripe.BillingMeterEventAdjustment.Object
        public var status: Stripe.BillingMeterEventAdjustment.Status
        public let type: Stripe.BillingMeterEventAdjustment.TypeValue
        public var cancel: Stripe.BillingMeterResourceBillingMeterEventAdjustmentCancel?

        public init(eventName: String, livemode: Bool, status: Stripe.BillingMeterEventAdjustment.Status, cancel: Stripe.BillingMeterResourceBillingMeterEventAdjustmentCancel? = nil) {
            self.eventName = eventName
            self.livemode = livemode
            self.status = status
            self.cancel = cancel
            self.object = .billingMeterEventAdjustment
            self.type = .cancel
        }

        private init(
            eventName: String,
            livemode: Bool,
            object: Stripe.BillingMeterEventAdjustment.Object,
            status: Stripe.BillingMeterEventAdjustment.Status,
            type: Stripe.BillingMeterEventAdjustment.TypeValue,
            cancel: Stripe.BillingMeterResourceBillingMeterEventAdjustmentCancel?
        ) {
            self.eventName = eventName
            self.livemode = livemode
            self.object = object
            self.status = status
            self.type = type
            self.cancel = cancel
        }
    }
}

extension Stripe.BillingMeterEventAdjustment.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingMeterEventAdjustment.Status {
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

extension Stripe.BillingMeterEventAdjustment.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.BillingMeterEventAdjustment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingMeterEventAdjustment = "billing.meter_event_adjustment"
    }
}

extension Stripe.BillingMeterEventAdjustment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case pending
        case other(String)
    }
}

extension Stripe.BillingMeterEventAdjustment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancel
    }
}
