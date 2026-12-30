public import Stripe

extension Stripe.SubscriptionItem {
    public static func invented(
        _ id: String = "si_test_1",
        price: Stripe.Price = .invented(),
        quantity: Int64? = 1,
        currentPeriodEnd: Int64? = nil
    ) -> Self {
        var made: Self = Stripe.Example.made(as: .subscriptionItem)
        made.id = id
        made.price = price
        made.quantity = quantity
        made.currentPeriodEnd = currentPeriodEnd
        return made
    }
}
