public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionCheckoutAddressDetails: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address
        public var name: String

        public init(address: Stripe.Address, name: String) {
            self.address = address
            self.name = name
        }
    }
}
