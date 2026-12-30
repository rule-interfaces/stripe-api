public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodStart: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodStart.TypeValue
        public var timestamp: Int64?

        public init(type: Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodStart.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodStart.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max_item_period_start": .maxItemPeriodStart
            case "phase_start": .phaseStart
            case "timestamp": .timestamp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maxItemPeriodStart: "max_item_period_start"
        case .phaseStart: "phase_start"
        case .timestamp: "timestamp"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodStart {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maxItemPeriodStart
        case phaseStart
        case timestamp
        case other(String)
    }
}
