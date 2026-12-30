public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialConnectionsTransaction: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var amount: Int64
        public var currency: String
        public var description: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.FinancialConnectionsTransaction.Object
        public var status: Stripe.FinancialConnectionsTransaction.Status
        public var statusTransitions: Stripe.BankConnectionsResourceTransactionResourceStatusTransitions
        public var transactedAt: Int64
        public var transactionRefresh: String
        public var updated: Int64

        public init(
            account: String,
            amount: Int64,
            currency: String,
            description: String,
            id: String,
            livemode: Bool,
            status: Stripe.FinancialConnectionsTransaction.Status,
            statusTransitions: Stripe.BankConnectionsResourceTransactionResourceStatusTransitions,
            transactedAt: Int64,
            transactionRefresh: String,
            updated: Int64
        ) {
            self.account = account
            self.amount = amount
            self.currency = currency
            self.description = description
            self.id = id
            self.livemode = livemode
            self.status = status
            self.statusTransitions = statusTransitions
            self.transactedAt = transactedAt
            self.transactionRefresh = transactionRefresh
            self.updated = updated
            self.object = .financialConnectionsTransaction
        }

        private init(
            account: String,
            amount: Int64,
            currency: String,
            description: String,
            id: String,
            livemode: Bool,
            object: Stripe.FinancialConnectionsTransaction.Object,
            status: Stripe.FinancialConnectionsTransaction.Status,
            statusTransitions: Stripe.BankConnectionsResourceTransactionResourceStatusTransitions,
            transactedAt: Int64,
            transactionRefresh: String,
            updated: Int64
        ) {
            self.account = account
            self.amount = amount
            self.currency = currency
            self.description = description
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.statusTransitions = statusTransitions
            self.transactedAt = transactedAt
            self.transactionRefresh = transactionRefresh
            self.updated = updated
        }
    }
}

extension Stripe.FinancialConnectionsTransaction.Object {
    public var description: String { rawValue }
}

extension Stripe.FinancialConnectionsTransaction.Status {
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

extension Stripe.FinancialConnectionsTransaction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case financialConnectionsTransaction = "financial_connections.transaction"
    }
}

extension Stripe.FinancialConnectionsTransaction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case posted
        case void
        case other(String)
    }
}
