public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutUsBankAccountPaymentMethodOptions: Hashable, Sendable, JSON.Coded {
        public var financialConnections: Stripe.CheckoutFinancialConnectionsPaymentMethodOptions?
        public var setupFutureUsage: Stripe.CheckoutUsBankAccountPaymentMethodOptions.SetupFutureUsage?
        public var targetDate: String?
        public var verificationMethod: Stripe.CheckoutUsBankAccountPaymentMethodOptions.VerificationMethod?

        public init(
            financialConnections: Stripe.CheckoutFinancialConnectionsPaymentMethodOptions? = nil,
            setupFutureUsage: Stripe.CheckoutUsBankAccountPaymentMethodOptions.SetupFutureUsage? = nil,
            targetDate: String? = nil,
            verificationMethod: Stripe.CheckoutUsBankAccountPaymentMethodOptions.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.setupFutureUsage = setupFutureUsage
            self.targetDate = targetDate
            self.verificationMethod = verificationMethod
        }
    }
}

extension Stripe.CheckoutUsBankAccountPaymentMethodOptions.SetupFutureUsage {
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

extension Stripe.CheckoutUsBankAccountPaymentMethodOptions.VerificationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "instant": .instant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .instant: "instant"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutUsBankAccountPaymentMethodOptions {
    public enum SetupFutureUsage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case offSession
        case onSession
        case other(String)
    }
}

extension Stripe.CheckoutUsBankAccountPaymentMethodOptions {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case instant
        case other(String)
    }
}
