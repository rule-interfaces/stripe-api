public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryTransactionsResourceBalanceImpact: Hashable, Sendable, JSON.Coded {
        public var cash: Int64
        public var inboundPending: Int64
        public var outboundPending: Int64

        public init(cash: Int64, inboundPending: Int64, outboundPending: Int64) {
            self.cash = cash
            self.inboundPending = inboundPending
            self.outboundPending = outboundPending
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryTransactionsResourceAbstractTransactionResourceStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var postedAt: Int64?
        public var voidAt: Int64?

        public init(postedAt: Int64? = nil, voidAt: Int64? = nil) {
            self.postedAt = postedAt
            self.voidAt = voidAt
        }
    }
}
