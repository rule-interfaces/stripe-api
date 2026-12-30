public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentPaymentMethodOptionsAcssDebit: Hashable, Sendable, JSON.Coded {
        public var currency: Stripe.SetupIntentPaymentMethodOptionsAcssDebit.Currency?
        public var mandateOptions: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsAcssDebit?
        public var verificationMethod: Stripe.SetupIntentPaymentMethodOptionsAcssDebit.VerificationMethod?

        public init(
            currency: Stripe.SetupIntentPaymentMethodOptionsAcssDebit.Currency? = nil,
            mandateOptions: Stripe.SetupIntentPaymentMethodOptionsMandateOptionsAcssDebit? = nil,
            verificationMethod: Stripe.SetupIntentPaymentMethodOptionsAcssDebit.VerificationMethod? = nil
        ) {
            self.currency = currency
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsAcssDebit.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cad": .cad
            case "usd": .usd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cad: "cad"
        case .usd: "usd"
        case .other(let value): value
        }
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsAcssDebit.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "instant": .instant
            case "microdeposits": .microdeposits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .instant: "instant"
        case .microdeposits: "microdeposits"
        case .other(let value): value
        }
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsAcssDebit {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cad
        case usd
        case other(String)
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsAcssDebit {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
        case other(String)
    }
}
