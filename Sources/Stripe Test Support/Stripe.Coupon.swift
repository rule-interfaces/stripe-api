public import Stripe

extension Stripe.Coupon {
    public static func invented(
        _ id: String = "coupon_test_1",
        name: String? = nil,
        duration: Duration = .once,
        percentOff: Double? = nil,
        amountOff: Int64? = nil,
        valid: Bool = true
    ) -> Self {
        var made: Self = Stripe.Example.made(as: .coupon)
        made.id = id
        made.name = name
        made.duration = duration
        made.percentOff = percentOff
        made.amountOff = amountOff
        made.valid = valid
        return made
    }
}
