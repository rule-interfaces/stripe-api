public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerCashBalanceTransaction: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var currency: String
        public var customer: Stripe.Expandable<Stripe.Customer>
        public var endingBalance: Int64
        public var id: String
        public var livemode: Bool
        public var netAmount: Int64
        public let object: Stripe.CustomerCashBalanceTransaction.Object
        public var type: Stripe.CustomerCashBalanceTransaction.TypeValue
        public var adjustedForOverdraft: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceAdjustedForOverdraft?
        public var appliedToPayment: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceAppliedToPaymentTransaction?
        public var customerAccount: String?
        public var funded: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransaction?
        public var refundedFromPayment: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceRefundedFromPaymentTransaction?
        public var transferredToBalance: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceTransferredToBalance?
        public var unappliedFromPayment: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceUnappliedFromPaymentTransaction?

        public init(
            created: Int64,
            currency: String,
            customer: Stripe.Expandable<Stripe.Customer>,
            endingBalance: Int64,
            id: String,
            livemode: Bool,
            netAmount: Int64,
            type: Stripe.CustomerCashBalanceTransaction.TypeValue,
            adjustedForOverdraft: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceAdjustedForOverdraft? = nil,
            appliedToPayment: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceAppliedToPaymentTransaction? = nil,
            customerAccount: String? = nil,
            funded: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransaction? = nil,
            refundedFromPayment: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceRefundedFromPaymentTransaction? = nil,
            transferredToBalance: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceTransferredToBalance? = nil,
            unappliedFromPayment: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceUnappliedFromPaymentTransaction? = nil
        ) {
            self.created = created
            self.currency = currency
            self.customer = customer
            self.endingBalance = endingBalance
            self.id = id
            self.livemode = livemode
            self.netAmount = netAmount
            self.type = type
            self.adjustedForOverdraft = adjustedForOverdraft
            self.appliedToPayment = appliedToPayment
            self.customerAccount = customerAccount
            self.funded = funded
            self.refundedFromPayment = refundedFromPayment
            self.transferredToBalance = transferredToBalance
            self.unappliedFromPayment = unappliedFromPayment
            self.object = .customerCashBalanceTransaction
        }

        private init(
            created: Int64,
            currency: String,
            customer: Stripe.Expandable<Stripe.Customer>,
            endingBalance: Int64,
            id: String,
            livemode: Bool,
            netAmount: Int64,
            object: Stripe.CustomerCashBalanceTransaction.Object,
            type: Stripe.CustomerCashBalanceTransaction.TypeValue,
            adjustedForOverdraft: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceAdjustedForOverdraft?,
            appliedToPayment: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceAppliedToPaymentTransaction?,
            customerAccount: String?,
            funded: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceFundedTransaction?,
            refundedFromPayment: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceRefundedFromPaymentTransaction?,
            transferredToBalance: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceTransferredToBalance?,
            unappliedFromPayment: Stripe.CustomerBalanceResourceCashBalanceTransactionResourceUnappliedFromPaymentTransaction?
        ) {
            self.created = created
            self.currency = currency
            self.customer = customer
            self.endingBalance = endingBalance
            self.id = id
            self.livemode = livemode
            self.netAmount = netAmount
            self.object = object
            self.type = type
            self.adjustedForOverdraft = adjustedForOverdraft
            self.appliedToPayment = appliedToPayment
            self.customerAccount = customerAccount
            self.funded = funded
            self.refundedFromPayment = refundedFromPayment
            self.transferredToBalance = transferredToBalance
            self.unappliedFromPayment = unappliedFromPayment
        }
    }
}

extension Stripe.CustomerCashBalanceTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.CustomerCashBalanceTransaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjusted_for_overdraft": .adjustedForOverdraft
            case "applied_to_payment": .appliedToPayment
            case "funded": .funded
            case "funding_reversed": .fundingReversed
            case "refunded_from_payment": .refundedFromPayment
            case "return_canceled": .returnCanceled
            case "return_initiated": .returnInitiated
            case "transferred_to_balance": .transferredToBalance
            case "unapplied_from_payment": .unappliedFromPayment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustedForOverdraft: "adjusted_for_overdraft"
        case .appliedToPayment: "applied_to_payment"
        case .funded: "funded"
        case .fundingReversed: "funding_reversed"
        case .refundedFromPayment: "refunded_from_payment"
        case .returnCanceled: "return_canceled"
        case .returnInitiated: "return_initiated"
        case .transferredToBalance: "transferred_to_balance"
        case .unappliedFromPayment: "unapplied_from_payment"
        case .other(let value): value
        }
    }
}

extension Stripe.CustomerCashBalanceTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customerCashBalanceTransaction = "customer_cash_balance_transaction"
    }
}

extension Stripe.CustomerCashBalanceTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustedForOverdraft
        case appliedToPayment
        case funded
        case fundingReversed
        case refundedFromPayment
        case returnCanceled
        case returnInitiated
        case transferredToBalance
        case unappliedFromPayment
        case other(String)
    }
}
