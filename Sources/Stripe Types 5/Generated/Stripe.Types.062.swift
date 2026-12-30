public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscountSource: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.DiscountSource.TypeValue
        public var coupon: Stripe.Expandable<Stripe.Coupon>?

        public init(coupon: Stripe.Expandable<Stripe.Coupon>? = nil) {
            self.coupon = coupon
            self.type = .coupon
        }

        private init(type: Stripe.DiscountSource.TypeValue, coupon: Stripe.Expandable<Stripe.Coupon>?) {
            self.type = type
            self.coupon = coupon
        }
    }
}

extension Stripe.DiscountSource.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.DiscountSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case coupon
    }
}
