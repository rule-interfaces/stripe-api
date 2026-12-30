public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductResourceTaxSettingsHeadOffice: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address

        public init(address: Stripe.Address) {
            self.address = address
        }
    }
}
