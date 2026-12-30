public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceDetail: Hashable, Sendable, JSON.Coded {
        public var available: [Stripe.BalanceAmount]

        public init(available: [Stripe.BalanceAmount]) {
            self.available = available
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceDetailUngated: Hashable, Sendable, JSON.Coded {
        public var available: [Stripe.BalanceAmount]
        public var pending: [Stripe.BalanceAmount]

        public init(available: [Stripe.BalanceAmount], pending: [Stripe.BalanceAmount]) {
            self.available = available
            self.pending = pending
        }
    }
}
