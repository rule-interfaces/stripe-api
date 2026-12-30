public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingSettlement: Hashable, Sendable, JSON.Coded {
        public var bin: String
        public var clearingDate: Int64
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var livemode: Bool
        public var metadata: [String: String]
        public var network: Stripe.IssuingSettlement.Network
        public var networkSettlementIdentifier: String
        public let object: Stripe.IssuingSettlement.Object
        public var settlementService: String
        public var status: Stripe.IssuingSettlement.Status
        public var transactionCount: Int64
        public var interchangeFeesAmount: Int64?
        public var netTotalAmount: Int64?
        public var networkFeesAmount: Int64?
        public var transactionAmount: Int64?

        public init(
            bin: String,
            clearingDate: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            network: Stripe.IssuingSettlement.Network,
            networkSettlementIdentifier: String,
            settlementService: String,
            status: Stripe.IssuingSettlement.Status,
            transactionCount: Int64,
            interchangeFeesAmount: Int64? = nil,
            netTotalAmount: Int64? = nil,
            networkFeesAmount: Int64? = nil,
            transactionAmount: Int64? = nil
        ) {
            self.bin = bin
            self.clearingDate = clearingDate
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.network = network
            self.networkSettlementIdentifier = networkSettlementIdentifier
            self.settlementService = settlementService
            self.status = status
            self.transactionCount = transactionCount
            self.interchangeFeesAmount = interchangeFeesAmount
            self.netTotalAmount = netTotalAmount
            self.networkFeesAmount = networkFeesAmount
            self.transactionAmount = transactionAmount
            self.object = .issuingSettlement
        }

        private init(
            bin: String,
            clearingDate: Int64,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            metadata: [String: String],
            network: Stripe.IssuingSettlement.Network,
            networkSettlementIdentifier: String,
            object: Stripe.IssuingSettlement.Object,
            settlementService: String,
            status: Stripe.IssuingSettlement.Status,
            transactionCount: Int64,
            interchangeFeesAmount: Int64?,
            netTotalAmount: Int64?,
            networkFeesAmount: Int64?,
            transactionAmount: Int64?
        ) {
            self.bin = bin
            self.clearingDate = clearingDate
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.metadata = metadata
            self.network = network
            self.networkSettlementIdentifier = networkSettlementIdentifier
            self.object = object
            self.settlementService = settlementService
            self.status = status
            self.transactionCount = transactionCount
            self.interchangeFeesAmount = interchangeFeesAmount
            self.netTotalAmount = netTotalAmount
            self.networkFeesAmount = networkFeesAmount
            self.transactionAmount = transactionAmount
        }
    }
}

extension Stripe.IssuingSettlement.Network {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "maestro": .maestro
            case "mastercard": .mastercard
            case "visa": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maestro: "maestro"
        case .mastercard: "mastercard"
        case .visa: "visa"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingSettlement.Object {
    public var description: String { rawValue }
}

extension Stripe.IssuingSettlement.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingSettlement {
    public enum Network: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maestro
        case mastercard
        case visa
        case other(String)
    }
}

extension Stripe.IssuingSettlement {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuingSettlement = "issuing.settlement"
    }
}

extension Stripe.IssuingSettlement {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case pending
        case other(String)
    }
}
