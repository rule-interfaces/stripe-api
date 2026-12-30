public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicePaymentMethodOptionsPix: Hashable, Sendable, JSON.Coded {
        public var amountIncludesIof: Stripe.InvoicePaymentMethodOptionsPix.AmountIncludesIof?
        public var expiresAfterSeconds: Int64?

        public init(amountIncludesIof: Stripe.InvoicePaymentMethodOptionsPix.AmountIncludesIof? = nil, expiresAfterSeconds: Int64? = nil) {
            self.amountIncludesIof = amountIncludesIof
            self.expiresAfterSeconds = expiresAfterSeconds
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsPix.AmountIncludesIof {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.InvoicePaymentMethodOptionsPix {
    public enum AmountIncludesIof: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}
