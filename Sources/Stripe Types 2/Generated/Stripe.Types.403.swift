public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourcePauseScheduleUnusedTimeFrom: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.SubscriptionSchedulesResourcePauseScheduleUnusedTimeFrom.TypeValue

        public init(type: Stripe.SubscriptionSchedulesResourcePauseScheduleUnusedTimeFrom.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleUnusedTimeFrom.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "item_current_period_start": .itemCurrentPeriodStart
            case "none": .none
            case "pause_at": .pauseAt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .itemCurrentPeriodStart: "item_current_period_start"
        case .none: "none"
        case .pauseAt: "pause_at"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleUnusedTimeFrom {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemCurrentPeriodStart
        case none
        case pauseAt
        case other(String)
    }
}
