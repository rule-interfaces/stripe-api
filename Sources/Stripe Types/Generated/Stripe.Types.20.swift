public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryTransaction: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var balanceImpact: Stripe.TreasuryTransactionsResourceBalanceImpact
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var description: String
        public var financialAccount: String
        public var flowType: Stripe.TreasuryTransaction.FlowType
        public var id: String
        public var livemode: Bool
        public let object: Stripe.TreasuryTransaction.Object
        public var status: Stripe.TreasuryTransaction.Status
        public var statusTransitions: Stripe.TreasuryTransactionsResourceAbstractTransactionResourceStatusTransitions
        public var entries: Stripe.TreasuryTransaction.Entries?
        public var flow: String?
        public var flowDetails: Stripe.Indirect<Stripe.TreasuryTransactionsResourceFlowDetails>?

        public init(
            amount: Int64,
            balanceImpact: Stripe.TreasuryTransactionsResourceBalanceImpact,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            description: String,
            financialAccount: String,
            flowType: Stripe.TreasuryTransaction.FlowType,
            id: String,
            livemode: Bool,
            status: Stripe.TreasuryTransaction.Status,
            statusTransitions: Stripe.TreasuryTransactionsResourceAbstractTransactionResourceStatusTransitions,
            entries: Stripe.TreasuryTransaction.Entries? = nil,
            flow: String? = nil,
            flowDetails: Stripe.Indirect<Stripe.TreasuryTransactionsResourceFlowDetails>? = nil
        ) {
            self.amount = amount
            self.balanceImpact = balanceImpact
            self.created = created
            self.currency = currency
            self.description = description
            self.financialAccount = financialAccount
            self.flowType = flowType
            self.id = id
            self.livemode = livemode
            self.status = status
            self.statusTransitions = statusTransitions
            self.entries = entries
            self.flow = flow
            self.flowDetails = flowDetails
            self.object = .treasuryTransaction
        }

        private init(
            amount: Int64,
            balanceImpact: Stripe.TreasuryTransactionsResourceBalanceImpact,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            description: String,
            financialAccount: String,
            flowType: Stripe.TreasuryTransaction.FlowType,
            id: String,
            livemode: Bool,
            object: Stripe.TreasuryTransaction.Object,
            status: Stripe.TreasuryTransaction.Status,
            statusTransitions: Stripe.TreasuryTransactionsResourceAbstractTransactionResourceStatusTransitions,
            entries: Stripe.TreasuryTransaction.Entries?,
            flow: String?,
            flowDetails: Stripe.Indirect<Stripe.TreasuryTransactionsResourceFlowDetails>?
        ) {
            self.amount = amount
            self.balanceImpact = balanceImpact
            self.created = created
            self.currency = currency
            self.description = description
            self.financialAccount = financialAccount
            self.flowType = flowType
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.statusTransitions = statusTransitions
            self.entries = entries
            self.flow = flow
            self.flowDetails = flowDetails
        }
    }
}

extension Stripe.TreasuryTransaction.Entries.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryTransaction.Entries {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension Stripe.TreasuryTransaction.FlowType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit_reversal": .creditReversal
            case "debit_reversal": .debitReversal
            case "inbound_transfer": .inboundTransfer
            case "issuing_authorization": .issuingAuthorization
            case "other": .other
            case "outbound_payment": .outboundPayment
            case "outbound_transfer": .outboundTransfer
            case "received_credit": .receivedCredit
            case "received_debit": .receivedDebit
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditReversal: "credit_reversal"
        case .debitReversal: "debit_reversal"
        case .inboundTransfer: "inbound_transfer"
        case .issuingAuthorization: "issuing_authorization"
        case .other: "other"
        case .outboundPayment: "outbound_payment"
        case .outboundTransfer: "outbound_transfer"
        case .receivedCredit: "received_credit"
        case .receivedDebit: "received_debit"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.TreasuryTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryTransaction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "posted": .posted
            case "void": .void
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .posted: "posted"
        case .void: "void"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryTransaction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var data: [Stripe.TreasuryTransactionEntry]
        public var hasMore: Bool
        public let object: Stripe.TreasuryTransaction.Entries.Object
        public var url: String

        public init(data: [Stripe.TreasuryTransactionEntry], hasMore: Bool, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.url = url
            self.object = .list
        }

        private init(data: [Stripe.TreasuryTransactionEntry], hasMore: Bool, object: Stripe.TreasuryTransaction.Entries.Object, url: String) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.url = url
        }
    }
}

extension Stripe.TreasuryTransaction {
    public enum FlowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditReversal
        case debitReversal
        case inboundTransfer
        case issuingAuthorization
        case other
        case outboundPayment
        case outboundTransfer
        case receivedCredit
        case receivedDebit
        case otherValue(String)
    }
}

extension Stripe.TreasuryTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryTransaction = "treasury.transaction"
    }
}

extension Stripe.TreasuryTransaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case posted
        case void
        case other(String)
    }
}
