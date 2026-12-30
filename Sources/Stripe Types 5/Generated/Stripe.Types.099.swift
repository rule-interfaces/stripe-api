public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingRateDeliveryEstimate: Hashable, Sendable, JSON.Coded {
        public var maximum: Stripe.ShippingRateDeliveryEstimateBound?
        public var minimum: Stripe.ShippingRateDeliveryEstimateBound?

        public init(maximum: Stripe.ShippingRateDeliveryEstimateBound? = nil, minimum: Stripe.ShippingRateDeliveryEstimateBound? = nil) {
            self.maximum = maximum
            self.minimum = minimum
        }
    }
}
