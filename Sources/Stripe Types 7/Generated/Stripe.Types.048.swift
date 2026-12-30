public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferReversal: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public let object: Stripe.TransferReversal.Object
        public var transfer: Stripe.Expandable<Stripe.Transfer>
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var destinationPaymentRefund: Stripe.Expandable<Stripe.Refund>?
        public var metadata: [String: String]?
        public var sourceRefund: Stripe.Expandable<Stripe.Refund>?

        public init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            transfer: Stripe.Expandable<Stripe.Transfer>,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            destinationPaymentRefund: Stripe.Expandable<Stripe.Refund>? = nil,
            metadata: [String: String]? = nil,
            sourceRefund: Stripe.Expandable<Stripe.Refund>? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.id = id
            self.transfer = transfer
            self.balanceTransaction = balanceTransaction
            self.destinationPaymentRefund = destinationPaymentRefund
            self.metadata = metadata
            self.sourceRefund = sourceRefund
            self.object = .transferReversal
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            object: Stripe.TransferReversal.Object,
            transfer: Stripe.Expandable<Stripe.Transfer>,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            destinationPaymentRefund: Stripe.Expandable<Stripe.Refund>?,
            metadata: [String: String]?,
            sourceRefund: Stripe.Expandable<Stripe.Refund>?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.id = id
            self.object = object
            self.transfer = transfer
            self.balanceTransaction = balanceTransaction
            self.destinationPaymentRefund = destinationPaymentRefund
            self.metadata = metadata
            self.sourceRefund = sourceRefund
        }
    }
}

extension Stripe.TransferReversal.Object {
    public var description: String { rawValue }
}

extension Stripe.TransferReversal {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferReversal = "transfer_reversal"
    }
}
