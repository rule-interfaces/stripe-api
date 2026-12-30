public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedBaseConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var features: JSON

        public init(enabled: Bool, features: JSON) {
            self.enabled = enabled
            self.features = features
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceAmountBySourceType: Hashable, Sendable, JSON.Coded {
        public var bankAccount: Int64?
        public var card: Int64?
        public var fpx: Int64?

        public init(bankAccount: Int64? = nil, card: Int64? = nil, fpx: Int64? = nil) {
            self.bankAccount = bankAccount
            self.card = card
            self.fpx = fpx
        }
    }
}
