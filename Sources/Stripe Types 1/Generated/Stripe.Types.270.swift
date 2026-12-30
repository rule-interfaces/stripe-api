public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsBancontact: Hashable, Sendable, JSON.Coded {
        public var preferredLanguage: Stripe.InvoicePaymentMethodOptionsBancontact.PreferredLanguage

        public init(preferredLanguage: Stripe.InvoicePaymentMethodOptionsBancontact.PreferredLanguage) {
            self.preferredLanguage = preferredLanguage
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsBancontact.PreferredLanguage {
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

extension Stripe.InvoicePaymentMethodOptionsBancontact {
    public enum PreferredLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case de
        case en
        case fr
        case nl
        case other(String)
    }
}
