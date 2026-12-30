public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StackableDiscountWithDiscountSettingsAndDiscountEnd: Hashable, Sendable, JSON.Coded {
        public var coupon: Stripe.Expandable<Stripe.Coupon>?
        public var discount: Stripe.Expandable<Stripe.Discount>?
        public var promotionCode: Stripe.Expandable<Stripe.PromotionCode>?

        public init(coupon: Stripe.Expandable<Stripe.Coupon>? = nil, discount: Stripe.Expandable<Stripe.Discount>? = nil, promotionCode: Stripe.Expandable<Stripe.PromotionCode>? = nil) {
            self.coupon = coupon
            self.discount = discount
            self.promotionCode = promotionCode
        }
    }
}
