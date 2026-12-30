public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryDebitReversal: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public var network: Stripe.TreasuryDebitReversal.Network
        public let object: Stripe.TreasuryDebitReversal.Object
        public var receivedDebit: String
        public var status: Stripe.TreasuryDebitReversal.Status
        public var statusTransitions: Stripe.TreasuryReceivedDebitsResourceStatusTransitions
        public var financialAccount: String?
        public var hostedRegulatoryReceiptUrl: String?
        public var linkedFlows: Stripe.TreasuryReceivedDebitsResourceDebitReversalLinkedFlows?
        public var transaction: Stripe.Expandable<Stripe.TreasuryTransaction>?

        public init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            network: Stripe.TreasuryDebitReversal.Network,
            receivedDebit: String,
            status: Stripe.TreasuryDebitReversal.Status,
            statusTransitions: Stripe.TreasuryReceivedDebitsResourceStatusTransitions,
            financialAccount: String? = nil,
            hostedRegulatoryReceiptUrl: String? = nil,
            linkedFlows: Stripe.TreasuryReceivedDebitsResourceDebitReversalLinkedFlows? = nil,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.network = network
            self.receivedDebit = receivedDebit
            self.status = status
            self.statusTransitions = statusTransitions
            self.financialAccount = financialAccount
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.linkedFlows = linkedFlows
            self.transaction = transaction
            self.object = .treasuryDebitReversal
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            network: Stripe.TreasuryDebitReversal.Network,
            object: Stripe.TreasuryDebitReversal.Object,
            receivedDebit: String,
            status: Stripe.TreasuryDebitReversal.Status,
            statusTransitions: Stripe.TreasuryReceivedDebitsResourceStatusTransitions,
            financialAccount: String?,
            hostedRegulatoryReceiptUrl: String?,
            linkedFlows: Stripe.TreasuryReceivedDebitsResourceDebitReversalLinkedFlows?,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.network = network
            self.object = object
            self.receivedDebit = receivedDebit
            self.status = status
            self.statusTransitions = statusTransitions
            self.financialAccount = financialAccount
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.linkedFlows = linkedFlows
            self.transaction = transaction
        }
    }
}

extension Stripe.TreasuryDebitReversal.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "card": .card
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .card: "card"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryDebitReversal.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryDebitReversal.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "processing": .processing
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .processing: "processing"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryDebitReversal {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case card
        case other(String)
    }
}

extension Stripe.TreasuryDebitReversal {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryDebitReversal = "treasury.debit_reversal"
    }
}

extension Stripe.TreasuryDebitReversal {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case processing
        case succeeded
        case other(String)
    }
}
