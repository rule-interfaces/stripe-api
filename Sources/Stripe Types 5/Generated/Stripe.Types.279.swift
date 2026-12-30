public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsCardWalletVisaCheckout: Hashable, Sendable, JSON.Coded {
        public var billingAddress: Stripe.Address?
        public var email: String?
        public var name: String?
        public var shippingAddress: Stripe.Address?

        public init(billingAddress: Stripe.Address? = nil, email: String? = nil, name: String? = nil, shippingAddress: Stripe.Address? = nil) {
            self.billingAddress = billingAddress
            self.email = email
            self.name = name
            self.shippingAddress = shippingAddress
        }
    }
}
