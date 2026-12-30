public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsAcssDebitMandateOptions: Hashable, Sendable, JSON.Coded {
        public var transactionType: Stripe.InvoicePaymentMethodOptionsAcssDebitMandateOptions.TransactionType?

        public init(transactionType: Stripe.InvoicePaymentMethodOptionsAcssDebitMandateOptions.TransactionType? = nil) {
            self.transactionType = transactionType
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsAcssDebitMandateOptions.TransactionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "business": .business
            case "personal": .personal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "business"
        case .personal: "personal"
        case .other(let value): value
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsAcssDebitMandateOptions {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case personal
        case other(String)
    }
}
