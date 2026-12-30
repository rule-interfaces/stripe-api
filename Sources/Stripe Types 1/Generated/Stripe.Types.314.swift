public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryDiscounts: Hashable, Sendable, JSON.Coded {
        public var corporateClientCode: String?
        public var coupon: String?
        public var maximumFreeMilesOrKilometers: Int64?

        public init(corporateClientCode: String? = nil, coupon: String? = nil, maximumFreeMilesOrKilometers: Int64? = nil) {
            self.corporateClientCode = corporateClientCode
            self.coupon = coupon
            self.maximumFreeMilesOrKilometers = maximumFreeMilesOrKilometers
        }
    }
}
