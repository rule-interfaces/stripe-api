public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceTransactionRefresh: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lastAttemptedAt: Int64
        public var status: Stripe.BankConnectionsResourceTransactionRefresh.Status
        public var nextRefreshAvailableAt: Int64?

        public init(id: String, lastAttemptedAt: Int64, status: Stripe.BankConnectionsResourceTransactionRefresh.Status, nextRefreshAvailableAt: Int64? = nil) {
            self.id = id
            self.lastAttemptedAt = lastAttemptedAt
            self.status = status
            self.nextRefreshAvailableAt = nextRefreshAvailableAt
        }
    }
}

extension Stripe.BankConnectionsResourceTransactionRefresh.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "pending": .pending
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .pending: "pending"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Stripe.BankConnectionsResourceTransactionRefresh {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case pending
        case succeeded
        case other(String)
    }
}
