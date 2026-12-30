public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsAcssDebit: Hashable, Sendable, JSON.Coded {
        public var mandateOptions: Stripe.InvoicePaymentMethodOptionsAcssDebitMandateOptions?
        public var verificationMethod: Stripe.InvoicePaymentMethodOptionsAcssDebit.VerificationMethod?

        public init(mandateOptions: Stripe.InvoicePaymentMethodOptionsAcssDebitMandateOptions? = nil, verificationMethod: Stripe.InvoicePaymentMethodOptionsAcssDebit.VerificationMethod? = nil) {
            self.mandateOptions = mandateOptions
            self.verificationMethod = verificationMethod
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsAcssDebit.VerificationMethod {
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

extension Stripe.InvoicePaymentMethodOptionsAcssDebit {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case instant
        case microdeposits
        case other(String)
    }
}
