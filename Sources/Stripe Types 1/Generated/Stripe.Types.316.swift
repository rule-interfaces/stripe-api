public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataLodgingDataResourceLodgingSupplementaryDiscount: Hashable, Sendable, JSON.Coded {
        public var corporateClientCode: String?
        public var coupon: String?

        public init(corporateClientCode: String? = nil, coupon: String? = nil) {
            self.corporateClientCode = corporateClientCode
            self.coupon = coupon
        }
    }
}
