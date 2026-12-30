public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClimateRemovalsOrderDeliveries: Hashable, Sendable, JSON.Coded {
        public var deliveredAt: Int64
        public var metricTons: String
        public var supplier: Stripe.ClimateSupplier
        public var location: Stripe.ClimateRemovalsLocation?
        public var registryUrl: String?

        public init(deliveredAt: Int64, metricTons: String, supplier: Stripe.ClimateSupplier, location: Stripe.ClimateRemovalsLocation? = nil, registryUrl: String? = nil) {
            self.deliveredAt = deliveredAt
            self.metricTons = metricTons
            self.supplier = supplier
            self.location = location
            self.registryUrl = registryUrl
        }
    }
}
