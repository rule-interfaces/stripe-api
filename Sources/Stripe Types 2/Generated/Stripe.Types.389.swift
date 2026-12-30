public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodEnd: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodEnd.TypeValue
        public var timestamp: Int64?

        public init(type: Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodEnd.TypeValue, timestamp: Int64? = nil) {
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodEnd.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "min_item_period_end": .minItemPeriodEnd
            case "phase_end": .phaseEnd
            case "timestamp": .timestamp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minItemPeriodEnd: "min_item_period_end"
        case .phaseEnd: "phase_end"
        case .timestamp: "timestamp"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulesResourceInvoiceItemPeriodResourcePeriodEnd {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minItemPeriodEnd
        case phaseEnd
        case timestamp
        case other(String)
    }
}
