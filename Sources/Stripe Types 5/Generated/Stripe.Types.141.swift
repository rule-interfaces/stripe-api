public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaypal: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var payerEmail: String?
        public var payerId: String?
        public var payerName: String?
        public var sellerProtection: Stripe.PaypalSellerProtection?
        public var transactionId: String?

        public init(
            country: String? = nil,
            payerEmail: String? = nil,
            payerId: String? = nil,
            payerName: String? = nil,
            sellerProtection: Stripe.PaypalSellerProtection? = nil,
            transactionId: String? = nil
        ) {
            self.country = country
            self.payerEmail = payerEmail
            self.payerId = payerId
            self.payerName = payerName
            self.sellerProtection = sellerProtection
            self.transactionId = transactionId
        }
    }
}
