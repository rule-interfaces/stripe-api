public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodRevolutPayDetailsResourceFundingResourceFundingCard: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        public var country: String?
        public var expMonth: Int64?
        public var expYear: Int64?
        public var funding: String?
        public var last4: String?

        public init(brand: String? = nil, country: String? = nil, expMonth: Int64? = nil, expYear: Int64? = nil, funding: String? = nil, last4: String? = nil) {
            self.brand = brand
            self.country = country
            self.expMonth = expMonth
            self.expYear = expYear
            self.funding = funding
            self.last4 = last4
        }
    }
}
