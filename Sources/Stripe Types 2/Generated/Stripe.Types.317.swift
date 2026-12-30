public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourcePausedStatusDetailsSubscription: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.SubscriptionsResourcePausedStatusDetailsSubscription.TypeValue

        public init(type: Stripe.SubscriptionsResourcePausedStatusDetailsSubscription.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.SubscriptionsResourcePausedStatusDetailsSubscription.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "final_payment_failure": .finalPaymentFailure
            case "first_payment_failure": .firstPaymentFailure
            case "pause_requested": .pauseRequested
            case "system": .system
            case "trial_end_without_payment_method": .trialEndWithoutPaymentMethod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .finalPaymentFailure: "final_payment_failure"
        case .firstPaymentFailure: "first_payment_failure"
        case .pauseRequested: "pause_requested"
        case .system: "system"
        case .trialEndWithoutPaymentMethod: "trial_end_without_payment_method"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionsResourcePausedStatusDetailsSubscription {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case finalPaymentFailure
        case firstPaymentFailure
        case pauseRequested
        case system
        case trialEndWithoutPaymentMethod
        case other(String)
    }
}
