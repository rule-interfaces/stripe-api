public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceBillingSchedulesBillUntil: Hashable, Sendable, JSON.Coded {
        public var computedTimestamp: Int64
        public var type: Stripe.SubscriptionsResourceBillingSchedulesBillUntil.TypeValue
        public var duration: Stripe.SubscriptionsResourceBillingSchedulesBillUntilDuration?
        public var timestamp: Int64?

        public init(
            computedTimestamp: Int64,
            type: Stripe.SubscriptionsResourceBillingSchedulesBillUntil.TypeValue,
            duration: Stripe.SubscriptionsResourceBillingSchedulesBillUntilDuration? = nil,
            timestamp: Int64? = nil
        ) {
            self.computedTimestamp = computedTimestamp
            self.type = type
            self.duration = duration
            self.timestamp = timestamp
        }
    }
}

extension Stripe.SubscriptionsResourceBillingSchedulesBillUntil.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "duration": .duration
            case "timestamp": .timestamp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .duration: "duration"
        case .timestamp: "timestamp"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionsResourceBillingSchedulesBillUntil {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case duration
        case timestamp
        case other(String)
    }
}
