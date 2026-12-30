public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsSofort: Hashable, Sendable, JSON.Coded {
        public var preferredLanguage: Stripe.PaymentMethodOptionsSofort.PreferredLanguage?
        public var setupFutureUsage: Stripe.PaymentMethodOptionsSofort.SetupFutureUsage?

        public init(preferredLanguage: Stripe.PaymentMethodOptionsSofort.PreferredLanguage? = nil, setupFutureUsage: Stripe.PaymentMethodOptionsSofort.SetupFutureUsage? = nil) {
            self.preferredLanguage = preferredLanguage
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.PaymentMethodOptionsSofort.PreferredLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "de": .de
            case "en": .en
            case "es": .es
            case "fr": .fr
            case "it": .it
            case "nl": .nl
            case "pl": .pl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .de: "de"
        case .en: "en"
        case .es: "es"
        case .fr: "fr"
        case .it: "it"
        case .nl: "nl"
        case .pl: "pl"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsSofort.SetupFutureUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "off_session": .offSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .offSession: "off_session"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsSofort {
    public enum PreferredLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case de
        case en
        case es
        case fr
        case it
        case nl
        case pl
        case other(String)
    }
}

extension Stripe.PaymentMethodOptionsSofort {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case other(String)
    }
}
