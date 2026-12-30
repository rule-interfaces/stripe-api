public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceTransaction: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var availableOn: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var fee: Int64
        public var feeDetails: [Stripe.Fee]
        public var id: String
        public var net: Int64
        public let object: Stripe.BalanceTransaction.Object
        public var reportingCategory: String
        public var status: String
        public var type: Stripe.BalanceTransaction.TypeValue
        public var balanceType: Stripe.BalanceTransaction.BalanceType?
        public var description: String?
        public var exchangeRate: Double?
        public var source: Stripe.BalanceTransaction.Source?

        public init(
            amount: Int64,
            availableOn: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            fee: Int64,
            feeDetails: [Stripe.Fee],
            id: String,
            net: Int64,
            reportingCategory: String,
            status: String,
            type: Stripe.BalanceTransaction.TypeValue,
            balanceType: Stripe.BalanceTransaction.BalanceType? = nil,
            description: String? = nil,
            exchangeRate: Double? = nil,
            source: Stripe.BalanceTransaction.Source? = nil
        ) {
            self.amount = amount
            self.availableOn = availableOn
            self.created = created
            self.currency = currency
            self.fee = fee
            self.feeDetails = feeDetails
            self.id = id
            self.net = net
            self.reportingCategory = reportingCategory
            self.status = status
            self.type = type
            self.balanceType = balanceType
            self.description = description
            self.exchangeRate = exchangeRate
            self.source = source
            self.object = .balanceTransaction
        }

        private init(
            amount: Int64,
            availableOn: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            fee: Int64,
            feeDetails: [Stripe.Fee],
            id: String,
            net: Int64,
            object: Stripe.BalanceTransaction.Object,
            reportingCategory: String,
            status: String,
            type: Stripe.BalanceTransaction.TypeValue,
            balanceType: Stripe.BalanceTransaction.BalanceType?,
            description: String?,
            exchangeRate: Double?,
            source: Stripe.BalanceTransaction.Source?
        ) {
            self.amount = amount
            self.availableOn = availableOn
            self.created = created
            self.currency = currency
            self.fee = fee
            self.feeDetails = feeDetails
            self.id = id
            self.net = net
            self.object = object
            self.reportingCategory = reportingCategory
            self.status = status
            self.type = type
            self.balanceType = balanceType
            self.description = description
            self.exchangeRate = exchangeRate
            self.source = source
        }
    }
}

extension Stripe.BalanceTransaction.BalanceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "issuing": .issuing
            case "payments": .payments
            case "refund_and_dispute_prefunding": .refundAndDisputePrefunding
            case "risk_reserved": .riskReserved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issuing: "issuing"
        case .payments: "payments"
        case .refundAndDisputePrefunding: "refund_and_dispute_prefunding"
        case .riskReserved: "risk_reserved"
        case .other(let value): value
        }
    }
}

extension Stripe.BalanceTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.BalanceTransaction.Source {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("issuing.authorization") { return .issuingAuthorization(try Stripe.IssuingAuthorization.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("charge") { return .charge(try Stripe.Charge.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("dispute") { return .dispute(try Stripe.Dispute.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("payout") { return .payout(try Stripe.Payout.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("application_fee") { return .applicationFee(try Stripe.ApplicationFee.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("issuing.transaction") { return .issuingTransaction(try Stripe.IssuingTransaction.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("issuing.dispute") { return .issuingDispute(try Stripe.IssuingDispute.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("transfer") { return .transfer(try Stripe.Transfer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("customer_cash_balance_transaction") {
                    return .customerCashBalanceTransaction(try Stripe.CustomerCashBalanceTransaction.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("topup") { return .topup(try Stripe.Topup.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("connect_collection_transfer") { return .connectCollectionTransfer(try Stripe.ConnectCollectionTransfer.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("fee_refund") { return .feeRefund(try Stripe.FeeRefund.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("transfer_reversal") { return .transferReversal(try Stripe.TransferReversal.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("refund") { return .refund(try Stripe.Refund.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("tax_deducted_at_source") { return .taxDeductedAtSource(try Stripe.TaxDeductedAtSource.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("reserve_transaction") { return .reserveTransaction(try Stripe.ReserveTransaction.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .applicationFee(let value): try Stripe.ApplicationFee.coder.json(value)
                case .charge(let value): try Stripe.Charge.coder.json(value)
                case .connectCollectionTransfer(let value): try Stripe.ConnectCollectionTransfer.coder.json(value)
                case .customerCashBalanceTransaction(let value): try Stripe.CustomerCashBalanceTransaction.coder.json(value)
                case .dispute(let value): try Stripe.Dispute.coder.json(value)
                case .feeRefund(let value): try Stripe.FeeRefund.coder.json(value)
                case .issuingAuthorization(let value): try Stripe.IssuingAuthorization.coder.json(value)
                case .issuingDispute(let value): try Stripe.IssuingDispute.coder.json(value)
                case .issuingTransaction(let value): try Stripe.IssuingTransaction.coder.json(value)
                case .payout(let value): try Stripe.Payout.coder.json(value)
                case .refund(let value): try Stripe.Refund.coder.json(value)
                case .reserveTransaction(let value): try Stripe.ReserveTransaction.coder.json(value)
                case .taxDeductedAtSource(let value): try Stripe.TaxDeductedAtSource.coder.json(value)
                case .topup(let value): try Stripe.Topup.coder.json(value)
                case .transfer(let value): try Stripe.Transfer.coder.json(value)
                case .transferReversal(let value): try Stripe.TransferReversal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.BalanceTransaction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjustment": .adjustment
            case "advance": .advance
            case "advance_funding": .advanceFunding
            case "anticipation_repayment": .anticipationRepayment
            case "application_fee": .applicationFee
            case "application_fee_refund": .applicationFeeRefund
            case "charge": .charge
            case "climate_order_purchase": .climateOrderPurchase
            case "climate_order_refund": .climateOrderRefund
            case "connect_collection_transfer": .connectCollectionTransfer
            case "contribution": .contribution
            case "fee_credit_funding": .feeCreditFunding
            case "inbound_transfer": .inboundTransfer
            case "inbound_transfer_reversal": .inboundTransferReversal
            case "issuing_authorization_hold": .issuingAuthorizationHold
            case "issuing_authorization_release": .issuingAuthorizationRelease
            case "issuing_dispute": .issuingDispute
            case "issuing_dispute_provisional_credit": .issuingDisputeProvisionalCredit
            case "issuing_dispute_provisional_credit_reversal": .issuingDisputeProvisionalCreditReversal
            case "issuing_transaction": .issuingTransaction
            case "obligation_outbound": .obligationOutbound
            case "obligation_reversal_inbound": .obligationReversalInbound
            case "payment": .payment
            case "payment_failure_refund": .paymentFailureRefund
            case "payment_network_reserve_hold": .paymentNetworkReserveHold
            case "payment_network_reserve_release": .paymentNetworkReserveRelease
            case "payment_refund": .paymentRefund
            case "payment_reversal": .paymentReversal
            case "payment_unreconciled": .paymentUnreconciled
            case "payout": .payout
            case "payout_cancel": .payoutCancel
            case "payout_failure": .payoutFailure
            case "payout_minimum_balance_hold": .payoutMinimumBalanceHold
            case "payout_minimum_balance_release": .payoutMinimumBalanceRelease
            case "refund": .refund
            case "refund_failure": .refundFailure
            case "reserve_hold": .reserveHold
            case "reserve_release": .reserveRelease
            case "reserve_transaction": .reserveTransaction
            case "reserved_funds": .reservedFunds
            case "stripe_balance_payment_debit": .stripeBalancePaymentDebit
            case "stripe_balance_payment_debit_reversal": .stripeBalancePaymentDebitReversal
            case "stripe_fee": .stripeFee
            case "stripe_fx_fee": .stripeFxFee
            case "tax_fee": .taxFee
            case "tax_fund": .taxFund
            case "topup": .topup
            case "topup_reversal": .topupReversal
            case "transfer": .transfer
            case "transfer_cancel": .transferCancel
            case "transfer_failure": .transferFailure
            case "transfer_refund": .transferRefund
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "adjustment"
        case .advance: "advance"
        case .advanceFunding: "advance_funding"
        case .anticipationRepayment: "anticipation_repayment"
        case .applicationFee: "application_fee"
        case .applicationFeeRefund: "application_fee_refund"
        case .charge: "charge"
        case .climateOrderPurchase: "climate_order_purchase"
        case .climateOrderRefund: "climate_order_refund"
        case .connectCollectionTransfer: "connect_collection_transfer"
        case .contribution: "contribution"
        case .feeCreditFunding: "fee_credit_funding"
        case .inboundTransfer: "inbound_transfer"
        case .inboundTransferReversal: "inbound_transfer_reversal"
        case .issuingAuthorizationHold: "issuing_authorization_hold"
        case .issuingAuthorizationRelease: "issuing_authorization_release"
        case .issuingDispute: "issuing_dispute"
        case .issuingDisputeProvisionalCredit: "issuing_dispute_provisional_credit"
        case .issuingDisputeProvisionalCreditReversal: "issuing_dispute_provisional_credit_reversal"
        case .issuingTransaction: "issuing_transaction"
        case .obligationOutbound: "obligation_outbound"
        case .obligationReversalInbound: "obligation_reversal_inbound"
        case .payment: "payment"
        case .paymentFailureRefund: "payment_failure_refund"
        case .paymentNetworkReserveHold: "payment_network_reserve_hold"
        case .paymentNetworkReserveRelease: "payment_network_reserve_release"
        case .paymentRefund: "payment_refund"
        case .paymentReversal: "payment_reversal"
        case .paymentUnreconciled: "payment_unreconciled"
        case .payout: "payout"
        case .payoutCancel: "payout_cancel"
        case .payoutFailure: "payout_failure"
        case .payoutMinimumBalanceHold: "payout_minimum_balance_hold"
        case .payoutMinimumBalanceRelease: "payout_minimum_balance_release"
        case .refund: "refund"
        case .refundFailure: "refund_failure"
        case .reserveHold: "reserve_hold"
        case .reserveRelease: "reserve_release"
        case .reserveTransaction: "reserve_transaction"
        case .reservedFunds: "reserved_funds"
        case .stripeBalancePaymentDebit: "stripe_balance_payment_debit"
        case .stripeBalancePaymentDebitReversal: "stripe_balance_payment_debit_reversal"
        case .stripeFee: "stripe_fee"
        case .stripeFxFee: "stripe_fx_fee"
        case .taxFee: "tax_fee"
        case .taxFund: "tax_fund"
        case .topup: "topup"
        case .topupReversal: "topup_reversal"
        case .transfer: "transfer"
        case .transferCancel: "transfer_cancel"
        case .transferFailure: "transfer_failure"
        case .transferRefund: "transfer_refund"
        case .other(let value): value
        }
    }
}

extension Stripe.BalanceTransaction {
    public enum BalanceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issuing
        case payments
        case refundAndDisputePrefunding
        case riskReserved
        case other(String)
    }
}

extension Stripe.BalanceTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case balanceTransaction = "balance_transaction"
    }
}

extension Stripe.BalanceTransaction {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case applicationFee(Stripe.ApplicationFee)
        indirect case charge(Stripe.Charge)
        indirect case connectCollectionTransfer(Stripe.ConnectCollectionTransfer)
        indirect case customerCashBalanceTransaction(Stripe.CustomerCashBalanceTransaction)
        indirect case dispute(Stripe.Dispute)
        indirect case feeRefund(Stripe.FeeRefund)
        indirect case issuingAuthorization(Stripe.IssuingAuthorization)
        indirect case issuingDispute(Stripe.IssuingDispute)
        indirect case issuingTransaction(Stripe.IssuingTransaction)
        indirect case payout(Stripe.Payout)
        indirect case refund(Stripe.Refund)
        indirect case reserveTransaction(Stripe.ReserveTransaction)
        indirect case taxDeductedAtSource(Stripe.TaxDeductedAtSource)
        indirect case topup(Stripe.Topup)
        indirect case transfer(Stripe.Transfer)
        indirect case transferReversal(Stripe.TransferReversal)
        case other(JSON)
    }
}

extension Stripe.BalanceTransaction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case advance
        case advanceFunding
        case anticipationRepayment
        case applicationFee
        case applicationFeeRefund
        case charge
        case climateOrderPurchase
        case climateOrderRefund
        case connectCollectionTransfer
        case contribution
        case feeCreditFunding
        case inboundTransfer
        case inboundTransferReversal
        case issuingAuthorizationHold
        case issuingAuthorizationRelease
        case issuingDispute
        case issuingDisputeProvisionalCredit
        case issuingDisputeProvisionalCreditReversal
        case issuingTransaction
        case obligationOutbound
        case obligationReversalInbound
        case payment
        case paymentFailureRefund
        case paymentNetworkReserveHold
        case paymentNetworkReserveRelease
        case paymentRefund
        case paymentReversal
        case paymentUnreconciled
        case payout
        case payoutCancel
        case payoutFailure
        case payoutMinimumBalanceHold
        case payoutMinimumBalanceRelease
        case refund
        case refundFailure
        case reserveHold
        case reserveRelease
        case reserveTransaction
        case reservedFunds
        case stripeBalancePaymentDebit
        case stripeBalancePaymentDebitReversal
        case stripeFee
        case stripeFxFee
        case taxFee
        case taxFund
        case topup
        case topupReversal
        case transfer
        case transferCancel
        case transferFailure
        case transferRefund
        case other(String)
    }
}
