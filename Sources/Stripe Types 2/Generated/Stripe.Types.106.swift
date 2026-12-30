public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryReceivedDebitsResourceStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var completedAt: Int64?

        public init(completedAt: Int64? = nil) {
            self.completedAt = completedAt
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourceBalance: Hashable, Sendable, JSON.Coded {
        public var cash: [String: Int64]
        public var inboundPending: [String: Int64]
        public var outboundPending: [String: Int64]

        public init(cash: [String: Int64], inboundPending: [String: Int64], outboundPending: [String: Int64]) {
            self.cash = cash
            self.inboundPending = inboundPending
            self.outboundPending = outboundPending
        }
    }
}
