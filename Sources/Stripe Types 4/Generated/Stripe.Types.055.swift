public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmationTokensResourceShipping: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address
        public var name: String
        public var phone: String?

        public init(address: Stripe.Address, name: String, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}
