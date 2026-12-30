public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsKlarna: Hashable, Sendable, JSON.Coded {
        public var location: String?
        public var payerDetails: Stripe.KlarnaPayerDetails?
        public var paymentMethodCategory: String?
        public var preferredLocale: String?
        public var reader: String?

        public init(location: String? = nil, payerDetails: Stripe.KlarnaPayerDetails? = nil, paymentMethodCategory: String? = nil, preferredLocale: String? = nil, reader: String? = nil) {
            self.location = location
            self.payerDetails = payerDetails
            self.paymentMethodCategory = paymentMethodCategory
            self.preferredLocale = preferredLocale
            self.reader = reader
        }
    }
}
