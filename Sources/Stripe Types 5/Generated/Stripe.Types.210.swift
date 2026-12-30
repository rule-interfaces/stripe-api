public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupIntentPaymentMethodOptionsUsBankAccount: Hashable, Sendable, JSON.Coded {
        public var financialConnections: Stripe.LinkedAccountOptionsCommon?
        public var mandateOptions: Stripe.PaymentMethodOptionsUsBankAccountMandateOptions?
        public var verificationMethod: Stripe.SetupIntentPaymentMethodOptionsUsBankAccount.VerificationMethod?

        public init(
            financialConnections: Stripe.LinkedAccountOptionsCommon? = nil,
            mandateOptions: Stripe.PaymentMethodOptionsUsBankAccountMandateOptions? = nil,
            verificationMethod: Stripe.SetupIntentPaymentMethodOptionsUsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension Stripe.SetupIntentPaymentMethodOptionsUsBankAccount.VerificationMethod {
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

extension Stripe.SetupIntentPaymentMethodOptionsUsBankAccount {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
        case other(String)
    }
}
