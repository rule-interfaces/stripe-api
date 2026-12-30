public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodConfigResourceDisplayPreference: Hashable, Sendable, JSON.Coded {
        public var preference: Stripe.PaymentMethodConfigResourceDisplayPreference.Preference
        public var value: Stripe.PaymentMethodConfigResourceDisplayPreference.Value
        public var overridable: Bool?

        public init(preference: Stripe.PaymentMethodConfigResourceDisplayPreference.Preference, value: Stripe.PaymentMethodConfigResourceDisplayPreference.Value, overridable: Bool? = nil) {
            self.preference = preference
            self.value = value
            self.overridable = overridable
        }
    }
}

extension Stripe.PaymentMethodConfigResourceDisplayPreference.Preference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodConfigResourceDisplayPreference.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodConfigResourceDisplayPreference {
    public enum Preference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case off
        case on
        case other(String)
    }
}

extension Stripe.PaymentMethodConfigResourceDisplayPreference {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}
