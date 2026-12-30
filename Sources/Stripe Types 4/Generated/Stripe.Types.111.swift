public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutAcssDebitPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var currency: Stripe.CheckoutAcssDebitPaymentMethodOptions.Currency?
        public var mandateOptions: Stripe.CheckoutAcssDebitMandateOptions?
        public var setupFutureUsage: Stripe.CheckoutAcssDebitPaymentMethodOptions.SetupFutureUsage?
        public var targetDate: String?
        public var verificationMethod: Stripe.CheckoutAcssDebitPaymentMethodOptions.VerificationMethod?

        public init(
            currency: Stripe.CheckoutAcssDebitPaymentMethodOptions.Currency? = nil,
            mandateOptions: Stripe.CheckoutAcssDebitMandateOptions? = nil,
            setupFutureUsage: Stripe.CheckoutAcssDebitPaymentMethodOptions.SetupFutureUsage? = nil,
            targetDate: String? = nil,
            verificationMethod: Stripe.CheckoutAcssDebitPaymentMethodOptions.VerificationMethod? = nil
        ) {
            self.currency = currency
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.verificationMethod = verificationMethod
        }
    }
}

extension Stripe.CheckoutAcssDebitPaymentMethodOptions.Currency {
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

extension Stripe.CheckoutAcssDebitPaymentMethodOptions.SetupFutureUsage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "off_session": .offSession
            case "on_session": .onSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .offSession: "off_session"
        case .onSession: "on_session"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutAcssDebitPaymentMethodOptions.VerificationMethod {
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

extension Stripe.CheckoutAcssDebitPaymentMethodOptions {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cad
        case usd
        case other(String)
    }
}

extension Stripe.CheckoutAcssDebitPaymentMethodOptions {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}

extension Stripe.CheckoutAcssDebitPaymentMethodOptions {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
        case other(String)
    }
}
