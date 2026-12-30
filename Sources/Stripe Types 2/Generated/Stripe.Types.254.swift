public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceCompletedSessions: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var limit: Int64

        public init(count: Int64, limit: Int64) {
            self.count = count
            self.limit = limit
        }
    }
}
