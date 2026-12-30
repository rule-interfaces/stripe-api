public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryCreditReversal: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var financialAccount: String
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public var network: Stripe.TreasuryCreditReversal.Network
        public let object: Stripe.TreasuryCreditReversal.Object
        public var receivedCredit: String
        public var status: Stripe.TreasuryCreditReversal.Status
        public var statusTransitions: Stripe.TreasuryReceivedCreditsResourceStatusTransitions
        public var hostedRegulatoryReceiptUrl: String?
        public var transaction: Stripe.Expandable<Stripe.TreasuryTransaction>?

        public init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            financialAccount: String,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            network: Stripe.TreasuryCreditReversal.Network,
            receivedCredit: String,
            status: Stripe.TreasuryCreditReversal.Status,
            statusTransitions: Stripe.TreasuryReceivedCreditsResourceStatusTransitions,
            hostedRegulatoryReceiptUrl: String? = nil,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>? = nil
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.network = network
            self.receivedCredit = receivedCredit
            self.status = status
            self.statusTransitions = statusTransitions
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.transaction = transaction
            self.object = .treasuryCreditReversal
        }

        private init(
            amount: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            financialAccount: String,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            network: Stripe.TreasuryCreditReversal.Network,
            object: Stripe.TreasuryCreditReversal.Object,
            receivedCredit: String,
            status: Stripe.TreasuryCreditReversal.Status,
            statusTransitions: Stripe.TreasuryReceivedCreditsResourceStatusTransitions,
            hostedRegulatoryReceiptUrl: String?,
            transaction: Stripe.Expandable<Stripe.TreasuryTransaction>?
        ) {
            self.amount = amount
            self.created = created
            self.currency = currency
            self.financialAccount = financialAccount
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.network = network
            self.object = object
            self.receivedCredit = receivedCredit
            self.status = status
            self.statusTransitions = statusTransitions
            self.hostedRegulatoryReceiptUrl = hostedRegulatoryReceiptUrl
            self.transaction = transaction
        }
    }
}

extension Stripe.TreasuryCreditReversal.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach": .ach
            case "stripe": .stripe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ach: "ach"
        case .stripe: "stripe"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryCreditReversal.Object {
    public var description: String { rawValue }
}

extension Stripe.TreasuryCreditReversal.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "posted": .posted
            case "processing": .processing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .posted: "posted"
        case .processing: "processing"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryCreditReversal {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ach
        case stripe
        case other(String)
    }
}

extension Stripe.TreasuryCreditReversal {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case treasuryCreditReversal = "treasury.credit_reversal"
    }
}

extension Stripe.TreasuryCreditReversal {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case posted
        case processing
        case other(String)
    }
}
