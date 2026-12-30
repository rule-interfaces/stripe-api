public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourceShippingDetails: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.PaymentsPrimitivesPaymentRecordsResourceAddress
        public var name: String?
        public var phone: String?

        public init(address: Stripe.PaymentsPrimitivesPaymentRecordsResourceAddress, name: String? = nil, phone: String? = nil) {
            self.address = address
            self.name = name
            self.phone = phone
        }
    }
}
