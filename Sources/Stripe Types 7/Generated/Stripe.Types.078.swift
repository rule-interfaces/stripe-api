public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesPaymentsInvoicePaymentAssociatedPayment: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.InvoicesPaymentsInvoicePaymentAssociatedPayment.TypeValue
        public var charge: Stripe.Expandable<Stripe.Charge>?
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?
        public var paymentRecord: Stripe.Expandable<Stripe.PaymentRecord>?

        public init(
            type: Stripe.InvoicesPaymentsInvoicePaymentAssociatedPayment.TypeValue,
            charge: Stripe.Expandable<Stripe.Charge>? = nil,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>? = nil,
            paymentRecord: Stripe.Expandable<Stripe.PaymentRecord>? = nil
        ) {
            self.type = type
            self.charge = charge
            self.paymentIntent = paymentIntent
            self.paymentRecord = paymentRecord
        }
    }
}

extension Stripe.InvoicesPaymentsInvoicePaymentAssociatedPayment.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "charge": .charge
            case "payment_intent": .paymentIntent
            case "payment_record": .paymentRecord
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .charge: "charge"
        case .paymentIntent: "payment_intent"
        case .paymentRecord: "payment_record"
        case .other(let value): value
        }
    }
}

extension Stripe.InvoicesPaymentsInvoicePaymentAssociatedPayment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case charge
        case paymentIntent
        case paymentRecord
        case other(String)
    }
}
