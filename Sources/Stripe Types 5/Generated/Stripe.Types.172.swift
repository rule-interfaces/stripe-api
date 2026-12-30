public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourceBillingDetails: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.PaymentsPrimitivesPaymentRecordsResourceAddress
        public var email: String?
        public var name: String?
        public var phone: String?

        public init(address: Stripe.PaymentsPrimitivesPaymentRecordsResourceAddress, email: String? = nil, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.email = email
            self.name = name
            self.phone = phone
        }
    }
}
