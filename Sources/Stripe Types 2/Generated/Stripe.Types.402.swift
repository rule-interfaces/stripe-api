public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourcePauseScheduleOutstandingUsageThrough: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.SubscriptionSchedulesResourcePauseScheduleOutstandingUsageThrough.TypeValue

        public init(type: Stripe.SubscriptionSchedulesResourcePauseScheduleOutstandingUsageThrough.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleOutstandingUsageThrough.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "pause_at": .pauseAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .pauseAt: "pause_at"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleOutstandingUsageThrough {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case pauseAt
        case other(String)
    }
}
