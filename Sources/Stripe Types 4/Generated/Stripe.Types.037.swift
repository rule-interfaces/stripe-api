public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2MoneyManagementTransaction: Hashable, Sendable, JSON.Coded {
        public var amount: Stripe.V2MoneyManagementTransaction.Amount
        public var balanceImpact: Stripe.V2MoneyManagementTransaction.BalanceImpact
        public var category: Stripe.V2MoneyManagementTransaction.Category
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var financialAccount: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.V2MoneyManagementTransaction.Object
        public var regulatoryReceipt: Stripe.V2MoneyManagementTransaction.RegulatoryReceipt
        public var status: Stripe.V2MoneyManagementTransaction.Status
        public var statusTransitions: Stripe.V2MoneyManagementTransaction.StatusTransitions
        public var counterparty: Stripe.V2MoneyManagementTransaction.Counterparty?
        public var description: String?
        public var flow: Stripe.V2MoneyManagementTransaction.Flow?
        public var metadata: [String: String]?

        public init(
            amount: Stripe.V2MoneyManagementTransaction.Amount,
            balanceImpact: Stripe.V2MoneyManagementTransaction.BalanceImpact,
            category: Stripe.V2MoneyManagementTransaction.Category,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            financialAccount: String,
            id: String,
            livemode: Bool,
            regulatoryReceipt: Stripe.V2MoneyManagementTransaction.RegulatoryReceipt,
            status: Stripe.V2MoneyManagementTransaction.Status,
            statusTransitions: Stripe.V2MoneyManagementTransaction.StatusTransitions,
            counterparty: Stripe.V2MoneyManagementTransaction.Counterparty? = nil,
            description: String? = nil,
            flow: Stripe.V2MoneyManagementTransaction.Flow? = nil,
            metadata: [String: String]? = nil
        ) {
            self.amount = amount
            self.balanceImpact = balanceImpact
            self.category = category
            self.created = created
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.regulatoryReceipt = regulatoryReceipt
            self.status = status
            self.statusTransitions = statusTransitions
            self.counterparty = counterparty
            self.description = description
            self.flow = flow
            self.metadata = metadata
            self.object = .v2MoneyManagementTransaction
        }

        private init(
            amount: Stripe.V2MoneyManagementTransaction.Amount,
            balanceImpact: Stripe.V2MoneyManagementTransaction.BalanceImpact,
            category: Stripe.V2MoneyManagementTransaction.Category,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            financialAccount: String,
            id: String,
            livemode: Bool,
            object: Stripe.V2MoneyManagementTransaction.Object,
            regulatoryReceipt: Stripe.V2MoneyManagementTransaction.RegulatoryReceipt,
            status: Stripe.V2MoneyManagementTransaction.Status,
            statusTransitions: Stripe.V2MoneyManagementTransaction.StatusTransitions,
            counterparty: Stripe.V2MoneyManagementTransaction.Counterparty?,
            description: String?,
            flow: Stripe.V2MoneyManagementTransaction.Flow?,
            metadata: [String: String]?
        ) {
            self.amount = amount
            self.balanceImpact = balanceImpact
            self.category = category
            self.created = created
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.object = object
            self.regulatoryReceipt = regulatoryReceipt
            self.status = status
            self.statusTransitions = statusTransitions
            self.counterparty = counterparty
            self.description = description
            self.flow = flow
            self.metadata = metadata
        }
    }
}

extension Stripe.V2MoneyManagementTransaction.BalanceImpact {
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

extension Stripe.V2MoneyManagementTransaction.BalanceImpact {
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

extension Stripe.V2MoneyManagementTransaction.BalanceImpact {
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

extension Stripe.V2MoneyManagementTransaction.Category {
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

extension Stripe.V2MoneyManagementTransaction.Flow.TypeValue {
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

extension Stripe.V2MoneyManagementTransaction.Flow {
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

extension Stripe.V2MoneyManagementTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.V2MoneyManagementTransaction.RegulatoryReceipt.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "not_applicable": .notApplicable
            case "pending": .pending
            case "url_expired": .urlExpired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .notApplicable: "not_applicable"
        case .pending: "pending"
        case .urlExpired: "url_expired"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementTransaction.RegulatoryReceipt {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case notApplicable
        case pending
        case urlExpired
        case other(String)
    }
}

extension Stripe.V2MoneyManagementTransaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "posted": .posted
            case "void": .void
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .posted: "posted"
        case .void: "void"
        case .other(let value): value
        }
    }
}

extension Stripe.V2MoneyManagementTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var value: Int64

        public init(currency: String, value: Int64) {
            self.currency = currency
            self.value = value
        }
    }
}

extension Stripe.V2MoneyManagementTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceImpact: Hashable, Sendable, JSON.Coded {
        public var available: Stripe.V2MoneyManagementTransaction.BalanceImpact.Available
        public var inboundPending: Stripe.V2MoneyManagementTransaction.BalanceImpact.InboundPending
        public var outboundPending: Stripe.V2MoneyManagementTransaction.BalanceImpact.OutboundPending

        public init(
            available: Stripe.V2MoneyManagementTransaction.BalanceImpact.Available,
            inboundPending: Stripe.V2MoneyManagementTransaction.BalanceImpact.InboundPending,
            outboundPending: Stripe.V2MoneyManagementTransaction.BalanceImpact.OutboundPending
        ) {
            self.available = available
            self.inboundPending = inboundPending
            self.outboundPending = outboundPending
        }
    }
}

extension Stripe.V2MoneyManagementTransaction {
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

extension Stripe.V2MoneyManagementTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Counterparty: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Stripe.V2MoneyManagementTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flow: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.V2MoneyManagementTransaction.Flow.TypeValue
        public var adjustment: String?
        public var currencyConversion: String?
        public var feeBatch: String?
        public var inboundTransfer: String?
        public var outboundPayment: String?
        public var outboundTransfer: String?
        public var receivedCredit: String?
        public var receivedDebit: String?

        public init(
            type: Stripe.V2MoneyManagementTransaction.Flow.TypeValue,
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

extension Stripe.V2MoneyManagementTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v2MoneyManagementTransaction = "v2.money_management.transaction"
    }
}

extension Stripe.V2MoneyManagementTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegulatoryReceipt: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.V2MoneyManagementTransaction.RegulatoryReceipt.Status
        public var url: String?
        public var urlExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: Stripe.V2MoneyManagementTransaction.RegulatoryReceipt.Status, url: String? = nil, urlExpiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.url = url
            self.urlExpiresAt = urlExpiresAt
        }
    }
}

extension Stripe.V2MoneyManagementTransaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case posted
        case void
        case other(String)
    }
}

extension Stripe.V2MoneyManagementTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTransitions: Hashable, Sendable, JSON.Coded {
        public var postedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var voidAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(postedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, voidAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.postedAt = postedAt
            self.voidAt = voidAt
        }
    }
}
