public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalAfterExpiration: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.PortalAfterExpiration.TypeValue
        public var customerLogin: Stripe.PortalAfterExpirationCustomerLogin?

        public init(customerLogin: Stripe.PortalAfterExpirationCustomerLogin? = nil) {
            self.customerLogin = customerLogin
            self.type = .customerLogin
        }

        private init(type: Stripe.PortalAfterExpiration.TypeValue, customerLogin: Stripe.PortalAfterExpirationCustomerLogin?) {
            self.type = type
            self.customerLogin = customerLogin
        }
    }
}

extension Stripe.PortalAfterExpiration.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.PortalAfterExpiration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customerLogin = "customer_login"
    }
}
