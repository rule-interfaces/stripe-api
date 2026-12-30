public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsIndustryMetadataCarRentalDataResourceCarRentalSupplementaryLocation: Hashable, Sendable, JSON.Coded {
        public var address: Stripe.Address?
        public var locationName: String?
        public var time: Int64?

        public init(address: Stripe.Address? = nil, locationName: String? = nil, time: Int64? = nil) {
            self.address = address
            self.locationName = locationName
            self.time = time
        }
    }
}
