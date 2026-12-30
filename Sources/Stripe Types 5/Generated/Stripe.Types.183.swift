public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsAcssDebit: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit?
        public var setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsAcssDebit.SetupFutureUsage?
        public var targetDate: String?
        public var verificationMethod: Stripe.PaymentIntentPaymentMethodOptionsAcssDebit.VerificationMethod?

        public init(
            mandateOptions: Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsAcssDebit? = nil,
            setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsAcssDebit.SetupFutureUsage? = nil,
            targetDate: String? = nil,
            verificationMethod: Stripe.PaymentIntentPaymentMethodOptionsAcssDebit.VerificationMethod? = nil
        ) {
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.verificationMethod = verificationMethod
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsAcssDebit.SetupFutureUsage {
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

extension Stripe.PaymentIntentPaymentMethodOptionsAcssDebit.VerificationMethod {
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

extension Stripe.PaymentIntentPaymentMethodOptionsAcssDebit {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsAcssDebit {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
        case other(String)
    }
}
