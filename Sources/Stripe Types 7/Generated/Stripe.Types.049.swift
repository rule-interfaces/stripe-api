public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var amountReversed: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public let object: Stripe.Transfer.Object
        public var reversals: Stripe.Transfer.Reversals
        public var reversed: Bool
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var description: String?
        public var destination: Stripe.Expandable<Stripe.Account>?
        public var destinationPayment: Stripe.Expandable<Stripe.Charge>?
        public var sourceTransaction: Stripe.Expandable<Stripe.Charge>?
        public var sourceType: String?
        public var transferGroup: String?

        public init(
            amount: Int64,
            amountReversed: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            reversals: Stripe.Transfer.Reversals,
            reversed: Bool,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            description: String? = nil,
            destination: Stripe.Expandable<Stripe.Account>? = nil,
            destinationPayment: Stripe.Expandable<Stripe.Charge>? = nil,
            sourceTransaction: Stripe.Expandable<Stripe.Charge>? = nil,
            sourceType: String? = nil,
            transferGroup: String? = nil
        ) {
            self.amount = amount
            self.amountReversed = amountReversed
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.reversals = reversals
            self.reversed = reversed
            self.balanceTransaction = balanceTransaction
            self.description = description
            self.destination = destination
            self.destinationPayment = destinationPayment
            self.sourceTransaction = sourceTransaction
            self.sourceType = sourceType
            self.transferGroup = transferGroup
            self.object = .transfer
        }

        private init(
            amount: Int64,
            amountReversed: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            object: Stripe.Transfer.Object,
            reversals: Stripe.Transfer.Reversals,
            reversed: Bool,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            description: String?,
            destination: Stripe.Expandable<Stripe.Account>?,
            destinationPayment: Stripe.Expandable<Stripe.Charge>?,
            sourceTransaction: Stripe.Expandable<Stripe.Charge>?,
            sourceType: String?,
            transferGroup: String?
        ) {
            self.amount = amount
            self.amountReversed = amountReversed
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.object = object
            self.reversals = reversals
            self.reversed = reversed
            self.balanceTransaction = balanceTransaction
            self.description = description
            self.destination = destination
            self.destinationPayment = destinationPayment
            self.sourceTransaction = sourceTransaction
            self.sourceType = sourceType
            self.transferGroup = transferGroup
        }
    }
}

extension Stripe.Transfer.Object {
    public var description: String { rawValue }
}

extension Stripe.Transfer.Reversals.Object {
    public var description: String { rawValue }
}

extension Stripe.Transfer.Reversals {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.Transfer {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transfer
    }
}

extension Stripe.Transfer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reversals: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TransferReversal]
        public var hasMore: Bool
        public let object: Stripe.Transfer.Reversals.Object
        public var url: String

        public init(data: [Stripe.TransferReversal], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TransferReversal], hasMore: Bool, object: Stripe.Transfer.Reversals.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}
