public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentPaymentMethodOptionsUsBankAccount: Hashable, Sendable, JSON.Coded {
        public var financialConnections: Stripe.LinkedAccountOptionsCommon?
        public var mandateOptions: Stripe.PaymentMethodOptionsUsBankAccountMandateOptions?
        public var setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.SetupFutureUsage?
        public var targetDate: String?
        public var transactionPurpose: Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.TransactionPurpose?
        public var verificationMethod: Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.VerificationMethod?

        public init(
            financialConnections: Stripe.LinkedAccountOptionsCommon? = nil,
            mandateOptions: Stripe.PaymentMethodOptionsUsBankAccountMandateOptions? = nil,
            setupFutureUsage: Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.SetupFutureUsage? = nil,
            targetDate: String? = nil,
            transactionPurpose: Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.TransactionPurpose? = nil,
            verificationMethod: Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.mandateOptions = mandateOptions
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.transactionPurpose = transactionPurpose
            self.verificationMethod = verificationMethod
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.SetupFutureUsage {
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

extension Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.TransactionPurpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "goods": .goods
            case "other": .other
            case "services": .services
            case "unspecified": .unspecified
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .goods: "goods"
        case .other: "other"
        case .services: "services"
        case .unspecified: "unspecified"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount.VerificationMethod {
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

extension Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount {
    public enum TransactionPurpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goods
        case other
        case services
        case unspecified
        case otherValue(String)
    }
}

extension Stripe.PaymentIntentPaymentMethodOptionsUsBankAccount {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
        case other(String)
    }
}
