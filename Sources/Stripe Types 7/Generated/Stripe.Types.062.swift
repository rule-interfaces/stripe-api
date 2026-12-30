public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNoteRefund: Hashable, Sendable, JSON.Coded {
        public var amountRefunded: Int64
        public var refund: Stripe.Expandable<Stripe.Refund>
        public var paymentRecordRefund: Stripe.CreditNotesPaymentRecordRefund?
        public var type: Stripe.CreditNoteRefund.TypeValue?

        public init(
            amountRefunded: Int64,
            refund: Stripe.Expandable<Stripe.Refund>,
            paymentRecordRefund: Stripe.CreditNotesPaymentRecordRefund? = nil,
            type: Stripe.CreditNoteRefund.TypeValue? = nil
        ) {
            self.amountRefunded = amountRefunded
            self.refund = refund
            self.paymentRecordRefund = paymentRecordRefund
            self.type = type
        }
    }
}

extension Stripe.CreditNoteRefund.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payment_record_refund": .paymentRecordRefund
            case "refund": .refund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paymentRecordRefund: "payment_record_refund"
        case .refund: "refund"
        case .other(let value): value
        }
    }
}

extension Stripe.CreditNoteRefund {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentRecordRefund
        case refund
        case other(String)
    }
}
