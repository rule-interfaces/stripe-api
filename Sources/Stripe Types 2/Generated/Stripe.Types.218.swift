public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodOptionsBancontact: Hashable, Sendable, JSON.Coded {
        public var preferredLanguage: Stripe.PaymentMethodOptionsBancontact.PreferredLanguage
        public var setupFutureUsage: Stripe.PaymentMethodOptionsBancontact.SetupFutureUsage?

        public init(preferredLanguage: Stripe.PaymentMethodOptionsBancontact.PreferredLanguage, setupFutureUsage: Stripe.PaymentMethodOptionsBancontact.SetupFutureUsage? = nil) {
            self.preferredLanguage = preferredLanguage
            self.setupFutureUsage = setupFutureUsage
        }
    }
}

extension Stripe.PaymentMethodOptionsBancontact.PreferredLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "de": .de
            case "en": .en
            case "fr": .fr
            case "nl": .nl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .de: "de"
        case .en: "en"
        case .fr: "fr"
        case .nl: "nl"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentMethodOptionsBancontact.SetupFutureUsage {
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

extension Stripe.PaymentMethodOptionsBancontact {
    public enum PreferredLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case de
        case en
        case fr
        case nl
        case other(String)
    }
}

extension Stripe.PaymentMethodOptionsBancontact {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case other(String)
    }
}
