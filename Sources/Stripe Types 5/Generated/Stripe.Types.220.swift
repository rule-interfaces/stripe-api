public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasurySharedResourceBillingDetails: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address
        public var email: String?
        public var name: String?

        public init(address: Stripe.Address, email: String? = nil, name: String? = nil) {
            self.address = address
            self.email = email
            self.name = name
        }
    }
}
