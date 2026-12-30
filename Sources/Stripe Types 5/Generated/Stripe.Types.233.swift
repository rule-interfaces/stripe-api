public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFlowsRetention: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.PortalFlowsRetention.TypeValue
        public var couponOffer: Stripe.PortalFlowsCouponOffer?

        public init(couponOffer: Stripe.PortalFlowsCouponOffer? = nil) {
            self.couponOffer = couponOffer
            self.type = .couponOffer
        }

        private init(type: Stripe.PortalFlowsRetention.TypeValue, couponOffer: Stripe.PortalFlowsCouponOffer?) {
            self.type = type
            self.couponOffer = couponOffer
        }
    }
}

extension Stripe.PortalFlowsRetention.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.PortalFlowsRetention {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case couponOffer = "coupon_offer"
    }
}
