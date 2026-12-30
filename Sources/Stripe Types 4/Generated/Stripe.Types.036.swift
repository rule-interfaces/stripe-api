public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementTransactionEntry: Hashable, Sendable, JSON.Coded {
        public var balanceImpact: Stripe.V2MoneyManagementTransactionEntry.BalanceImpact
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementTransactionEntry.Object
        public var transaction: String
        public var transactionDetails: Stripe.V2MoneyManagementTransactionEntry.TransactionDetails

        public init(
            balanceImpact: Stripe.V2MoneyManagementTransactionEntry.BalanceImpact,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            transaction: String,
            transactionDetails: Stripe.V2MoneyManagementTransactionEntry.TransactionDetails
        ) {
            self.balanceImpact = balanceImpact
            self.created = created
            self.effectiveAt = effectiveAt
            self.id = id
            self.livemode = livemode
            self.transaction = transaction
            self.transactionDetails = transactionDetails
            self.object = .v2MoneyManagementTransactionEntry
        }

        private init(
            balanceImpact: Stripe.V2MoneyManagementTransactionEntry.BalanceImpact,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementTransactionEntry.Object,
            transaction: String,
            transactionDetails: Stripe.V2MoneyManagementTransactionEntry.TransactionDetails
        ) {
            self.balanceImpact = balanceImpact
            self.created = created
            self.effectiveAt = effectiveAt
            self.id = id
            self.livemode = livemode
            self.object = object
            self.transaction = transaction
            self.transactionDetails = transactionDetails
        }
    }
}

extension Stripe.V2MoneyManagementTransactionEntry.BalanceImpact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Available: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementTransactionEntry.BalanceImpact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundPending: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementTransactionEntry.BalanceImpact {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundPending: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementTransactionEntry.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementTransactionEntry.TransactionDetails.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjustment": .adjustment
            case "currency_conversion": .currencyConversion
            case "inbound_transfer": .inboundTransfer
            case "inbound_transfer_reversal": .inboundTransferReversal
            case "outbound_payment": .outboundPayment
            case "outbound_payment_reversal": .outboundPaymentReversal
            case "outbound_transfer": .outboundTransfer
            case "outbound_transfer_reversal": .outboundTransferReversal
            case "received_credit": .receivedCredit
            case "received_credit_reversal": .receivedCreditReversal
            case "received_debit": .receivedDebit
            case "received_debit_reversal": .receivedDebitReversal
            case "stripe_fee": .stripeFee
            case "stripe_fee_tax": .stripeFeeTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "adjustment"
        case .currencyConversion: "currency_conversion"
        case .inboundTransfer: "inbound_transfer"
        case .inboundTransferReversal: "inbound_transfer_reversal"
        case .outboundPayment: "outbound_payment"
        case .outboundPaymentReversal: "outbound_payment_reversal"
        case .outboundTransfer: "outbound_transfer"
        case .outboundTransferReversal: "outbound_transfer_reversal"
        case .receivedCredit: "received_credit"
        case .receivedCreditReversal: "received_credit_reversal"
        case .receivedDebit: "received_debit"
        case .receivedDebitReversal: "received_debit_reversal"
        case .stripeFee: "stripe_fee"
        case .stripeFeeTax: "stripe_fee_tax"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementTransactionEntry.TransactionDetails.Flow.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjustment": .adjustment
            case "currency_conversion": .currencyConversion
            case "fee_batch": .feeBatch
            case "inbound_transfer": .inboundTransfer
            case "outbound_payment": .outboundPayment
            case "outbound_transfer": .outboundTransfer
            case "received_credit": .receivedCredit
            case "received_debit": .receivedDebit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "adjustment"
        case .currencyConversion: "currency_conversion"
        case .feeBatch: "fee_batch"
        case .inboundTransfer: "inbound_transfer"
        case .outboundPayment: "outbound_payment"
        case .outboundTransfer: "outbound_transfer"
        case .receivedCredit: "received_credit"
        case .receivedDebit: "received_debit"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementTransactionEntry.TransactionDetails.Flow {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case currencyConversion
        case feeBatch
        case inboundTransfer
        case outboundPayment
        case outboundTransfer
        case receivedCredit
        case receivedDebit
        case other(String)
    }
}

extension Stripe.V2MoneyManagementTransactionEntry.TransactionDetails {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case currencyConversion
        case inboundTransfer
        case inboundTransferReversal
        case outboundPayment
        case outboundPaymentReversal
        case outboundTransfer
        case outboundTransferReversal
        case receivedCredit
        case receivedCreditReversal
        case receivedDebit
        case receivedDebitReversal
        case stripeFee
        case stripeFeeTax
        case other(String)
    }
}

extension Stripe.V2MoneyManagementTransactionEntry.TransactionDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flow: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2MoneyManagementTransactionEntry.TransactionDetails.Flow.TypeValue
        public var adjustment: String?
        public var currencyConversion: String?
        public var feeBatch: String?
        public var inboundTransfer: String?
        public var outboundPayment: String?
        public var outboundTransfer: String?
        public var receivedCredit: String?
        public var receivedDebit: String?

        public init(
            type: Stripe.V2MoneyManagementTransactionEntry.TransactionDetails.Flow.TypeValue,
            adjustment: String? = nil,
            currencyConversion: String? = nil,
            feeBatch: String? = nil,
            inboundTransfer: String? = nil,
            outboundPayment: String? = nil,
            outboundTransfer: String? = nil,
            receivedCredit: String? = nil,
            receivedDebit: String? = nil
        ) {
            self.type = type
            self.adjustment = adjustment
            self.currencyConversion = currencyConversion
            self.feeBatch = feeBatch
            self.inboundTransfer = inboundTransfer
            self.outboundPayment = outboundPayment
            self.outboundTransfer = outboundTransfer
            self.receivedCredit = receivedCredit
            self.receivedDebit = receivedDebit
        }
    }
}

extension Stripe.V2MoneyManagementTransactionEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceImpact: Hashable, Sendable, JSON.Coded {
        public var available: Stripe.V2MoneyManagementTransactionEntry.BalanceImpact.Available
        public var inboundPending: Stripe.V2MoneyManagementTransactionEntry.BalanceImpact.InboundPending
        public var outboundPending: Stripe.V2MoneyManagementTransactionEntry.BalanceImpact.OutboundPending

        public init(
            available: Stripe.V2MoneyManagementTransactionEntry.BalanceImpact.Available,
            inboundPending: Stripe.V2MoneyManagementTransactionEntry.BalanceImpact.InboundPending,
            outboundPending: Stripe.V2MoneyManagementTransactionEntry.BalanceImpact.OutboundPending
        ) {
            self.available = available
            self.inboundPending = inboundPending
            self.outboundPending = outboundPending
        }
    }
}

extension Stripe.V2MoneyManagementTransactionEntry {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementTransactionEntry = "v2.money_management.transaction_entry"
    }
}

extension Stripe.V2MoneyManagementTransactionEntry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionDetails: Hashable, Sendable, JSON.Coded {
        public var category: Stripe.V2MoneyManagementTransactionEntry.TransactionDetails.Category
        public var financialAccount: String
        public var flow: Stripe.V2MoneyManagementTransactionEntry.TransactionDetails.Flow?

        public init(
            category: Stripe.V2MoneyManagementTransactionEntry.TransactionDetails.Category,
            financialAccount: String,
            flow: Stripe.V2MoneyManagementTransactionEntry.TransactionDetails.Flow? = nil
        ) {
            self.category = category
            self.financialAccount = financialAccount
            self.flow = flow
        }
    }
}
