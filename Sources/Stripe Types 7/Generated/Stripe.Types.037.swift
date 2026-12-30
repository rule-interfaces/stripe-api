public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payout: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var arrivalDate: Int64
        public var automatic: Bool
        public var created: Int64
        public var currency: Coder::Coder.Text<ISO.`4217`.Code>
        public var id: String
        public var livemode: Bool
        public var method: String
        public let object: Stripe.Payout.Object
        public var reconciliationStatus: Stripe.Payout.ReconciliationStatus
        public var sourceType: String
        public var status: String
        public var type: Stripe.Payout.TypeValue
        public var applicationFee: Stripe.Expandable<Stripe.ApplicationFee>?
        public var applicationFeeAmount: Int64?
        public var balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var description: String?
        public var destination: Stripe.Payout.Destination?
        public var failureBalanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?
        public var failureCode: String?
        public var failureMessage: String?
        public var metadata: [String: String]?
        public var originalPayout: Stripe.Expandable<Stripe.Payout>?
        public var payoutMethod: String?
        public var reversedBy: Stripe.Expandable<Stripe.Payout>?
        public var statementDescriptor: String?
        public var traceId: Stripe.PayoutsTraceId?

        public init(
            amount: Int64,
            arrivalDate: Int64,
            automatic: Bool,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            method: String,
            reconciliationStatus: Stripe.Payout.ReconciliationStatus,
            sourceType: String,
            status: String,
            type: Stripe.Payout.TypeValue,
            applicationFee: Stripe.Expandable<Stripe.ApplicationFee>? = nil,
            applicationFeeAmount: Int64? = nil,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            description: String? = nil,
            destination: Stripe.Payout.Destination? = nil,
            failureBalanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>? = nil,
            failureCode: String? = nil,
            failureMessage: String? = nil,
            metadata: [String: String]? = nil,
            originalPayout: Stripe.Expandable<Stripe.Payout>? = nil,
            payoutMethod: String? = nil,
            reversedBy: Stripe.Expandable<Stripe.Payout>? = nil,
            statementDescriptor: String? = nil,
            traceId: Stripe.PayoutsTraceId? = nil
        ) {
            self.amount = amount
            self.arrivalDate = arrivalDate
            self.automatic = automatic
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.method = method
            self.reconciliationStatus = reconciliationStatus
            self.sourceType = sourceType
            self.status = status
            self.type = type
            self.applicationFee = applicationFee
            self.applicationFeeAmount = applicationFeeAmount
            self.balanceTransaction = balanceTransaction
            self.description = description
            self.destination = destination
            self.failureBalanceTransaction = failureBalanceTransaction
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.metadata = metadata
            self.originalPayout = originalPayout
            self.payoutMethod = payoutMethod
            self.reversedBy = reversedBy
            self.statementDescriptor = statementDescriptor
            self.traceId = traceId
            self.object = .payout
        }

        private init(
            amount: Int64,
            arrivalDate: Int64,
            automatic: Bool,
            created: Int64,
            currency: Coder::Coder.Text<ISO.`4217`.Code>,
            id: String,
            livemode: Bool,
            method: String,
            object: Stripe.Payout.Object,
            reconciliationStatus: Stripe.Payout.ReconciliationStatus,
            sourceType: String,
            status: String,
            type: Stripe.Payout.TypeValue,
            applicationFee: Stripe.Expandable<Stripe.ApplicationFee>?,
            applicationFeeAmount: Int64?,
            balanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            description: String?,
            destination: Stripe.Payout.Destination?,
            failureBalanceTransaction: Stripe.Expandable<Stripe.BalanceTransaction>?,
            failureCode: String?,
            failureMessage: String?,
            metadata: [String: String]?,
            originalPayout: Stripe.Expandable<Stripe.Payout>?,
            payoutMethod: String?,
            reversedBy: Stripe.Expandable<Stripe.Payout>?,
            statementDescriptor: String?,
            traceId: Stripe.PayoutsTraceId?
        ) {
            self.amount = amount
            self.arrivalDate = arrivalDate
            self.automatic = automatic
            self.created = created
            self.currency = currency
            self.id = id
            self.livemode = livemode
            self.method = method
            self.object = object
            self.reconciliationStatus = reconciliationStatus
            self.sourceType = sourceType
            self.status = status
            self.type = type
            self.applicationFee = applicationFee
            self.applicationFeeAmount = applicationFeeAmount
            self.balanceTransaction = balanceTransaction
            self.description = description
            self.destination = destination
            self.failureBalanceTransaction = failureBalanceTransaction
            self.failureCode = failureCode
            self.failureMessage = failureMessage
            self.metadata = metadata
            self.originalPayout = originalPayout
            self.payoutMethod = payoutMethod
            self.reversedBy = reversedBy
            self.statementDescriptor = statementDescriptor
            self.traceId = traceId
        }
    }
}

extension Stripe.Payout.Destination {
    public static var coder: Stripe.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("bank_account") { return .deletedBankAccount(try Stripe.DeletedBankAccount.coder.parse(json: json)) }
                if json.isObject && json["deleted"] == .bool(true) && json["object"] == .string("card") { return .deletedCard(try Stripe.DeletedCard.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("card") { return .card(try Stripe.Card.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("bank_account") { return .bankAccount(try Stripe.BankAccount.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .bankAccount(let value): try Stripe.BankAccount.coder.json(value)
                case .card(let value): try Stripe.Card.coder.json(value)
                case .deletedBankAccount(let value): try Stripe.DeletedBankAccount.coder.json(value)
                case .deletedCard(let value): try Stripe.DeletedCard.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Stripe.Payout.Object {
    public var description: String { rawValue }
}

extension Stripe.Payout.ReconciliationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "in_progress": .inProgress
            case "not_applicable": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .inProgress: "in_progress"
        case .notApplicable: "not_applicable"
        case .other(let value): value
        }
    }
}

extension Stripe.Payout.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank_account": .bankAccount
            case "card": .card
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bank_account"
        case .card: "card"
        case .other(let value): value
        }
    }
}

extension Stripe.Payout {
    public enum Destination: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case bankAccount(Stripe.BankAccount)
        indirect case card(Stripe.Card)
        indirect case deletedBankAccount(Stripe.DeletedBankAccount)
        indirect case deletedCard(Stripe.DeletedCard)
        case other(JSON)
    }
}

extension Stripe.Payout {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case payout
    }
}

extension Stripe.Payout {
    public enum ReconciliationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case inProgress
        case notApplicable
        case other(String)
    }
}

extension Stripe.Payout {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case card
        case other(String)
    }
}
