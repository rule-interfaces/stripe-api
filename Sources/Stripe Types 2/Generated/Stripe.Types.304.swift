public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFlowsSubscriptionUpdateConfirmDiscount: Hashable, Sendable, JSON.Coded {
        public var coupon: String?
        public var promotionCode: String?

        public init(coupon: String? = nil, promotionCode: String? = nil) {
            self.coupon = coupon
            self.promotionCode = promotionCode
        }
    }
}
