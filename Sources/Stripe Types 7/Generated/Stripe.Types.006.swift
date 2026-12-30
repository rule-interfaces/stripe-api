public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeeRefund: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var fee: Stripe.Expandable<Stripe.ApplicationFee>
        public var id: String
        public let object: Stripe.FeeRefund.Object
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var metadata: [String: String]?

        public init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            fee: Stripe.Expandable<Stripe.ApplicationFee>,
            id: String,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            metadata: [String: String]? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.fee = fee
            self.id = id
            self.balanceTransaction = balanceTransaction
            self.metadata = metadata
            self.object = .feeRefund
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            fee: Stripe.Expandable<Stripe.ApplicationFee>,
            id: String,
            object: Stripe.FeeRefund.Object,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            metadata: [String: String]?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.fee = fee
            self.id = id
            self.object = object
            self.balanceTransaction = balanceTransaction
            self.metadata = metadata
        }
    }
}

extension Stripe.FeeRefund.Object {
    public var description: String { rawValue }
}

extension Stripe.FeeRefund {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case feeRefund = "fee_refund"
    }
}
