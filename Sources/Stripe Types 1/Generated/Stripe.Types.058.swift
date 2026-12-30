public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankConnectionsResourceLinkAccountSessionLimits: Hashable, Sendable, JSON.Coded {
        public var accounts: Int64

        public init(accounts: Int64) {
            self.accounts = accounts
        }
    }
}
