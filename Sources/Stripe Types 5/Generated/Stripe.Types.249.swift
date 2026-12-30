public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsUsBankAccount: Hashable, Sendable, JSON.Coded {
        public var financialConnections: Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions?
        public var verificationMethod: Stripe.InvoicePaymentMethodOptionsUsBankAccount.VerificationMethod?

        public init(
            financialConnections: Stripe.InvoicePaymentMethodOptionsUsBankAccountLinkedAccountOptions? = nil,
            verificationMethod: Stripe.InvoicePaymentMethodOptionsUsBankAccount.VerificationMethod? = nil
        ) {
            self.financialConnections = financialConnections
            self.verificationMethod = verificationMethod
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsUsBankAccount.VerificationMethod {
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

extension Stripe.InvoicePaymentMethodOptionsUsBankAccount {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
        case other(String)
    }
}
