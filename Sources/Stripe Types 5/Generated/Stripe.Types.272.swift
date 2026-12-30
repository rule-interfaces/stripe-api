public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourcePauseScheduleResumeStatus: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeStatus.TypeValue
        public var error: Stripe.SubscriptionSchedulesResourcePauseScheduleStatusError?

        public init(type: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeStatus.TypeValue, error: Stripe.SubscriptionSchedulesResourcePauseScheduleStatusError? = nil) {
            self.type = type
            self.error = error
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleResumeStatus.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "pending": .pending
            case "requires_action": .requiresAction
            case "scheduled": .scheduled
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .pending: "pending"
        case .requiresAction: "requires_action"
        case .scheduled: "scheduled"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleResumeStatus {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case pending
        case requiresAction
        case scheduled
        case succeeded
        case other(String)
    }
}
