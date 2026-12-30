public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourceFinancialAddressesFeatures: Hashable, Sendable, JSON.Coded {
        public var aba: Stripe.TreasuryFinancialAccountsResourceAbaToggleSettings?

        public init(aba: Stripe.TreasuryFinancialAccountsResourceAbaToggleSettings? = nil) {
            self.aba = aba
        }
    }
}
