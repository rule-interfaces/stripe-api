public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourceStatusDetails: Hashable, Sendable, JSON.Coded {
        public var closed: Stripe.TreasuryFinancialAccountsResourceClosedStatusDetails?

        public init(closed: Stripe.TreasuryFinancialAccountsResourceClosedStatusDetails? = nil) {
            self.closed = closed
        }
    }
}
