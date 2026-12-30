public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodPaypal: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var payerEmail: String?
        public var payerId: String?

        public init(country: String? = nil, payerEmail: String? = nil, payerId: String? = nil) {
            self.country = country
            self.payerEmail = payerEmail
            self.payerId = payerId
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodPayto: Hashable, Sendable, JSON.Coded {
        public var bsbNumber: String?
        public var last4: String?
        public var payId: String?

        public init(bsbNumber: String? = nil, last4: String? = nil, payId: String? = nil) {
            self.bsbNumber = bsbNumber
            self.last4 = last4
            self.payId = payId
        }
    }
}
