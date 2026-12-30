public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceRefundPaymentAction: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var charge: Stripe.Expandable<Stripe.Charge>?
        public var metadata: [String: String]?
        public var paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>?
        public var reason: Stripe.TerminalReaderReaderResourceRefundPaymentAction.Reason?
        public var refund: Stripe.Expandable<Stripe.Refund>?
        public var refundApplicationFee: Bool?
        public var refundPaymentConfig: Stripe.TerminalReaderReaderResourceRefundPaymentConfig?
        public var reverseTransfer: Bool?

        public init(
            amount: Int64? = nil,
            charge: Stripe.Expandable<Stripe.Charge>? = nil,
            metadata: [String: String]? = nil,
            paymentIntent: Stripe.Expandable<Stripe.PaymentIntent>? = nil,
            reason: Stripe.TerminalReaderReaderResourceRefundPaymentAction.Reason? = nil,
            refund: Stripe.Expandable<Stripe.Refund>? = nil,
            refundApplicationFee: Bool? = nil,
            refundPaymentConfig: Stripe.TerminalReaderReaderResourceRefundPaymentConfig? = nil,
            reverseTransfer: Bool? = nil
        ) {
            self.amount = amount
            self.charge = charge
            self.metadata = metadata
            self.paymentIntent = paymentIntent
            self.reason = reason
            self.refund = refund
            self.refundApplicationFee = refundApplicationFee
            self.refundPaymentConfig = refundPaymentConfig
            self.reverseTransfer = reverseTransfer
        }
    }
}

extension Stripe.TerminalReaderReaderResourceRefundPaymentAction.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "duplicate": .duplicate
            case "fraudulent": .fraudulent
            case "requested_by_customer": .requestedByCustomer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .duplicate: "duplicate"
        case .fraudulent: "fraudulent"
        case .requestedByCustomer: "requested_by_customer"
        case .other(let value): value
        }
    }
}

extension Stripe.TerminalReaderReaderResourceRefundPaymentAction {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case duplicate
        case fraudulent
        case requestedByCustomer
        case other(String)
    }
}
