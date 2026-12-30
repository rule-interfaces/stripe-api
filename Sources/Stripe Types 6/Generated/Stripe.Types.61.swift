public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourceOutboundTransfers: Hashable, Sendable, JSON.Coded {
        public var ach: Stripe.TreasuryFinancialAccountsResourceOutboundAchToggleSettings?
        public var usDomesticWire: Stripe.TreasuryFinancialAccountsResourceToggleSettings?

        public init(ach: Stripe.TreasuryFinancialAccountsResourceOutboundAchToggleSettings? = nil, usDomesticWire: Stripe.TreasuryFinancialAccountsResourceToggleSettings? = nil) {
            self.ach = ach
            self.usDomesticWire = usDomesticWire
        }
    }
}
