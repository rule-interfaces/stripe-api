public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordSofort: Hashable, Sendable, JSON.Coded {
        public var bankCode: String?
        public var bankName: String?
        public var bic: String?
        public var country: String?
        public var generatedSepaDebit: Stripe.Expandable<Stripe.PaymentMethod>?
        public var generatedSepaDebitMandate: Stripe.Expandable<Stripe.Mandate>?
        public var ibanLast4: String?
        public var preferredLanguage: Stripe.PaymentMethodDetailsPaymentRecordSofort.PreferredLanguage?
        public var verifiedName: String?

        public init(
            bankCode: String? = nil,
            bankName: String? = nil,
            bic: String? = nil,
            country: String? = nil,
            generatedSepaDebit: Stripe.Expandable<Stripe.PaymentMethod>? = nil,
            generatedSepaDebitMandate: Stripe.Expandable<Stripe.Mandate>? = nil,
            ibanLast4: String? = nil,
            preferredLanguage: Stripe.PaymentMethodDetailsPaymentRecordSofort.PreferredLanguage? = nil,
            verifiedName: String? = nil
        ) {
            self.bankCode = bankCode
            self.bankName = bankName
            self.bic = bic
            self.country = country
            self.generatedSepaDebit = generatedSepaDebit
            self.generatedSepaDebitMandate = generatedSepaDebitMandate
            self.ibanLast4 = ibanLast4
            self.preferredLanguage = preferredLanguage
            self.verifiedName = verifiedName
        }
    }
}

extension Stripe.PaymentMethodDetailsPaymentRecordSofort.PreferredLanguage {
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

extension Stripe.PaymentMethodDetailsPaymentRecordSofort {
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
