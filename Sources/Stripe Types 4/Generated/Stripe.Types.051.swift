public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingDetails: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address?
        public var email: String?
        public var name: String?
        public var phone: String?
        public var taxId: String?

        public init(address: Stripe.Address? = nil, email: String? = nil, name: String? = nil, phone: String? = nil, taxId: String? = nil) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
            self.taxId = taxId
        }
    }
}
