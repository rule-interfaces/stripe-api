public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesResourceStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var finalizedAt: Int64?
        public var markedUncollectibleAt: Int64?
        public var paidAt: Int64?
        public var voidedAt: Int64?

        public init(finalizedAt: Int64? = nil, markedUncollectibleAt: Int64? = nil, paidAt: Int64? = nil, voidedAt: Int64? = nil) {
            self.finalizedAt = finalizedAt
            self.markedUncollectibleAt = markedUncollectibleAt
            self.paidAt = paidAt
            self.voidedAt = voidedAt
        }
    }
}
