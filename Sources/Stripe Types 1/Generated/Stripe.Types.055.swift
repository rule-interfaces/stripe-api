public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceOwnershipRefresh: Hashable, Sendable, JSON.Coded {
        public var lastAttemptedAt: Int64
        public var status: Stripe.BankConnectionsResourceOwnershipRefresh.Status
        public var nextRefreshAvailableAt: Int64?

        public init(lastAttemptedAt: Int64, status: Stripe.BankConnectionsResourceOwnershipRefresh.Status, nextRefreshAvailableAt: Int64? = nil) {
            self.lastAttemptedAt = lastAttemptedAt
            self.status = status
            self.nextRefreshAvailableAt = nextRefreshAvailableAt
        }
    }
}

extension Stripe.BankConnectionsResourceOwnershipRefresh.Status {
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

extension Stripe.BankConnectionsResourceOwnershipRefresh {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case pending
        case succeeded
        case other(String)
    }
}
