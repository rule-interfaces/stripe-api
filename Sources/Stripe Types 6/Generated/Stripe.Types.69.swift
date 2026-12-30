public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordLink: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var fundingSourceGroup: String?
        public var fundingSources: [Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSources]?

        public init(
            country: String? = nil,
            fundingSourceGroup: String? = nil,
            fundingSources: [Stripe.PaymentsPrimitivesPaymentRecordsApiResourcePaymentMethodLinkDetailsResourceFundingSources]? = nil
        ) {
            self.country = country
            self.fundingSourceGroup = fundingSourceGroup
            self.fundingSources = fundingSources
        }
    }
}
