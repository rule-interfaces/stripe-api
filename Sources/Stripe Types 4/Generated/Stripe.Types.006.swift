public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingMeter: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var customerMapping: Stripe.BillingMeterResourceCustomerMappingSettings
        public var defaultAggregation: Stripe.BillingMeterResourceAggregationSettings
        public var displayName: String
        public var eventName: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.BillingMeter.Object
        public var status: Stripe.BillingMeter.Status
        public var statusTransitions: Stripe.BillingMeterResourceBillingMeterStatusTransitions
        public var updated: Int64
        public var valueSettings: Stripe.BillingMeterResourceBillingMeterValue
        public var eventTimeWindow: Stripe.BillingMeter.EventTimeWindow?

        public init(
            created: Int64,
            customerMapping: Stripe.BillingMeterResourceCustomerMappingSettings,
            defaultAggregation: Stripe.BillingMeterResourceAggregationSettings,
            displayName: String,
            eventName: String,
            id: String,
            livemode: Bool,
            status: Stripe.BillingMeter.Status,
            statusTransitions: Stripe.BillingMeterResourceBillingMeterStatusTransitions,
            updated: Int64,
            valueSettings: Stripe.BillingMeterResourceBillingMeterValue,
            eventTimeWindow: Stripe.BillingMeter.EventTimeWindow? = nil
        ) {
            self.created = created
            self.customerMapping = customerMapping
            self.defaultAggregation = defaultAggregation
            self.displayName = displayName
            self.eventName = eventName
            self.id = id
            self.livemode = livemode
            self.status = status
            self.statusTransitions = statusTransitions
            self.updated = updated
            self.valueSettings = valueSettings
            self.eventTimeWindow = eventTimeWindow
            self.object = .billingMeter
        }

        private init(
            created: Int64,
            customerMapping: Stripe.BillingMeterResourceCustomerMappingSettings,
            defaultAggregation: Stripe.BillingMeterResourceAggregationSettings,
            displayName: String,
            eventName: String,
            id: String,
            livemode: Bool,
            object: Stripe.BillingMeter.Object,
            status: Stripe.BillingMeter.Status,
            statusTransitions: Stripe.BillingMeterResourceBillingMeterStatusTransitions,
            updated: Int64,
            valueSettings: Stripe.BillingMeterResourceBillingMeterValue,
            eventTimeWindow: Stripe.BillingMeter.EventTimeWindow?
        ) {
            self.created = created
            self.customerMapping = customerMapping
            self.defaultAggregation = defaultAggregation
            self.displayName = displayName
            self.eventName = eventName
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.statusTransitions = statusTransitions
            self.updated = updated
            self.valueSettings = valueSettings
            self.eventTimeWindow = eventTimeWindow
        }
    }
}

extension Stripe.BillingMeter.EventTimeWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "hour": .hour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .hour: "hour"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingMeter.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingMeter.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingMeter {
    public enum EventTimeWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case hour
        case other(String)
    }
}

extension Stripe.BillingMeter {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingMeter = "billing.meter"
    }
}

extension Stripe.BillingMeter {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
