public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourceInboundTransfers: Hashable, Sendable, JSON.Coded {
        public var ach: Stripe.TreasuryFinancialAccountsResourceInboundAchToggleSettings?

        public init(ach: Stripe.TreasuryFinancialAccountsResourceInboundAchToggleSettings? = nil) {
            self.ach = ach
        }
    }
}
