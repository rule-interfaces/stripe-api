public import Stripe

extension Stripe.Discount {
    public static func invented(_ id: String = "di_test_1", coupon: Stripe.Coupon = .invented()) -> Self {
        var made: Self = Stripe.Example.made(as: .discount)
        made.id = id
        made.source = .init(coupon: .object(.init(coupon)))
        return made
    }
}
