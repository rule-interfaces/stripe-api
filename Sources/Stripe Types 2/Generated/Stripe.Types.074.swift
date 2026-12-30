public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotesResourceStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var acceptedAt: Int64?
        public var canceledAt: Int64?
        public var finalizedAt: Int64?

        public init(acceptedAt: Int64? = nil, canceledAt: Int64? = nil, finalizedAt: Int64? = nil) {
            self.acceptedAt = acceptedAt
            self.canceledAt = canceledAt
            self.finalizedAt = finalizedAt
        }
    }
}
