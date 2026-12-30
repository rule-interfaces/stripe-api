public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourcePauseSchedulePauseStatus: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseStatus.TypeValue
        public var error: Stripe.SubscriptionSchedulesResourcePauseScheduleStatusError?

        public init(type: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseStatus.TypeValue, error: Stripe.SubscriptionSchedulesResourcePauseScheduleStatusError? = nil) {
            self.type = type
            self.error = error
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseSchedulePauseStatus.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "scheduled": .scheduled
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .scheduled: "scheduled"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseSchedulePauseStatus {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case scheduled
        case succeeded
        case other(String)
    }
}
