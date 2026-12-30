public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodCustom: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var displayName: String?
        public var logo: Stripe.CustomLogo?

        public init(type: String, displayName: String? = nil, logo: Stripe.CustomLogo? = nil) {
            self.type = type
            self.displayName = displayName
            self.logo = logo
        }
    }
}
