public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalSubscriptionPauseDuration: Hashable, Sendable, JSON.Coded {
        public var intervalOptions: [Stripe.PortalSubscriptionPauseIntervalOption]
        public var type: Stripe.PortalSubscriptionPauseDuration.TypeValue

        public init(intervalOptions: [Stripe.PortalSubscriptionPauseIntervalOption], type: Stripe.PortalSubscriptionPauseDuration.TypeValue) {
            self.intervalOptions = intervalOptions
            self.type = type
        }
    }
}

extension Stripe.PortalSubscriptionPauseDuration.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "indefinite": .indefinite
            case "interval_options": .intervalOptions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indefinite: "indefinite"
        case .intervalOptions: "interval_options"
        case .other(let value): value
        }
    }
}

extension Stripe.PortalSubscriptionPauseDuration {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indefinite
        case intervalOptions
        case other(String)
    }
}
