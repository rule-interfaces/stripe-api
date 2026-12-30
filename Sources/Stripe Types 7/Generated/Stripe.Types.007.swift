public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationFee: Hashable, Sendable, JSON.Coded {
        public var account: Stripe.Expandable<Stripe.Account>
        public var amount: Int64
        public var amountRefunded: Int64
        public var application: Stripe.Expandable<Stripe.Application>
        public var charge: Stripe.Expandable<Stripe.Charge>
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.ApplicationFee.Object
        public var refunded: Bool
        public var refunds: Stripe.ApplicationFee.Refunds
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var feeSource: Stripe.PlatformEarningFeeSource?
        public var originatingTransaction: Stripe.Expandable<Stripe.Charge>?

        public init(
            account: Stripe.Expandable<Stripe.Account>,
            amount: Int64,
            amountRefunded: Int64,
            application: Stripe.Expandable<Stripe.Application>,
            charge: Stripe.Expandable<Stripe.Charge>,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            refunded: Bool,
            refunds: Stripe.ApplicationFee.Refunds,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            feeSource: Stripe.PlatformEarningFeeSource? = nil,
            originatingTransaction: Stripe.Expandable<Stripe.Charge>? = nil
        ) {
            self.account = account
            self.amount = amount
            self.amountRefunded = amountRefunded
            self.application = application
            self.charge = charge
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.refunded = refunded
            self.refunds = refunds
            self.balanceTransaction = balanceTransaction
            self.feeSource = feeSource
            self.originatingTransaction = originatingTransaction
            self.object = .applicationFee
        }

        private init(
            account: Stripe.Expandable<Stripe.Account>,
            amount: Int64,
            amountRefunded: Int64,
            application: Stripe.Expandable<Stripe.Application>,
            charge: Stripe.Expandable<Stripe.Charge>,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            object: Stripe.ApplicationFee.Object,
            refunded: Bool,
            refunds: Stripe.ApplicationFee.Refunds,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            feeSource: Stripe.PlatformEarningFeeSource?,
            originatingTransaction: Stripe.Expandable<Stripe.Charge>?
        ) {
            self.account = account
            self.amount = amount
            self.amountRefunded = amountRefunded
            self.application = application
            self.charge = charge
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.object = object
            self.refunded = refunded
            self.refunds = refunds
            self.balanceTransaction = balanceTransaction
            self.feeSource = feeSource
            self.originatingTransaction = originatingTransaction
        }
    }
}

extension Stripe.ApplicationFee.Object {
    public var description: String { rawValue }
}

extension Stripe.ApplicationFee.Refunds.Object {
    public var description: String { rawValue }
}

extension Stripe.ApplicationFee.Refunds {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.ApplicationFee {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationFee = "application_fee"
    }
}

extension Stripe.ApplicationFee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refunds: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.FeeRefund]
        public var hasMore: Bool
        public let object: Stripe.ApplicationFee.Refunds.Object
        public var url: String

        public init(data: [Stripe.FeeRefund], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.FeeRefund], hasMore: Bool, object: Stripe.ApplicationFee.Refunds.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}
