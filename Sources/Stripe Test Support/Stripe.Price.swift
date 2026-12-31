public import Stripe

extension Stripe.Price {
    public static func invented(
        _ id: String = "price_test_1",
        product: Stripe.Price.Product = .text("prod_test_1"),
        lookupKey: String? = nil,
        nickname: String? = nil,
        unitAmount: Int64? = nil,
        interval: Stripe.Recurring.Interval? = nil
    ) -> Self {
        var made: Self = Stripe.Example.made(as: .price)
        made.recurring = interval.map { interval in
            var recurring: Stripe.Recurring = Stripe.Example.made(as: .recurring)
            recurring.interval = interval
            recurring.intervalCount = 1
            return recurring
        }
        made.id = id
        made.active = true
        made.product = product
        made.lookupKey = lookupKey
        made.nickname = nickname
        made.unitAmount = unitAmount
        made.currency = Stripe.currency(.eur)
        return made
    }
}
