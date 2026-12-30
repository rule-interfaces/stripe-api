public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceTaxSettingsStatusDetails: Hashable, Sendable, JSON.Coded {
        public var active: JSON?
        public var pending: Stripe.TaxProductResourceTaxSettingsStatusDetailsResourcePending?

        public init(active: JSON? = nil, pending: Stripe.TaxProductResourceTaxSettingsStatusDetailsResourcePending? = nil) {
            self.active = active
            self.pending = pending
        }
    }
}
