public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceNetAvailable: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var destination: String
        public var sourceTypes: Stripe.BalanceAmountBySourceType?

        public init(amount: Int64, destination: String, sourceTypes: Stripe.BalanceAmountBySourceType? = nil) {
            self.amount = amount
            self.destination = destination
            self.sourceTypes = sourceTypes
        }
    }
}
