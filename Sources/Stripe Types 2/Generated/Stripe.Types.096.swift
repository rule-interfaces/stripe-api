public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryInboundTransfersResourceInboundTransferResourceLinkedFlows: Hashable, Sendable, JSON.Coded {
        public var receivedDebit: String?

        public init(receivedDebit: String? = nil) {
            self.receivedDebit = receivedDebit
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryInboundTransfersResourceInboundTransferResourceStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var canceledAt: Int64?
        public var failedAt: Int64?
        public var succeededAt: Int64?

        public init(canceledAt: Int64? = nil, failedAt: Int64? = nil, succeededAt: Int64? = nil) {
            self.canceledAt = canceledAt
            self.failedAt = failedAt
            self.succeededAt = succeededAt
        }
    }
}
