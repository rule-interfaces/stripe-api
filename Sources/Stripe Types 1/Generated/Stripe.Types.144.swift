public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceBalanceApiResourceCashBalance: Hashable, Sendable, JSON.Coded {
        public var available: [String: Int64]?

        public init(available: [String: Int64]? = nil) {
            self.available = available
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceBalanceApiResourceCreditBalance: Hashable, Sendable, JSON.Coded {
        public var used: [String: Int64]?

        public init(used: [String: Int64]? = nil) {
            self.used = used
        }
    }
}
