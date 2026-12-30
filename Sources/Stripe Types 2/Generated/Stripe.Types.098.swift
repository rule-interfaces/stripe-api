public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryOutboundPaymentsResourceOutboundPaymentResourceStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var canceledAt: Int64?
        public var failedAt: Int64?
        public var postedAt: Int64?
        public var returnedAt: Int64?

        public init(canceledAt: Int64? = nil, failedAt: Int64? = nil, postedAt: Int64? = nil, returnedAt: Int64? = nil) {
            self.canceledAt = canceledAt
            self.failedAt = failedAt
            self.postedAt = postedAt
            self.returnedAt = returnedAt
        }
    }
}
