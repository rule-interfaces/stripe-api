public import Stripe

extension Stripe.Subscription {
    public static func invented(
        _ id: String = "sub_test_1",
        status: Status = .active,
        customer: String = "cus_test_1",
        items: [Stripe.SubscriptionItem] = [],
        metadata: [String: String] = [:],
        discounts: [Stripe.Discount] = [],
        change: (inout Self) -> Void = { _ in }
    ) -> Self {
        var made: Self = Stripe.Example.made(as: .subscription)
        made.id = id
        made.status = status
        made.customer = .text(customer)
        made.items.data = items
        made.currency = Stripe.currency(.eur)
        made.metadata = metadata
        made.discounts = discounts.map { .object(.init($0)) }
        made.cancelAtPeriodEnd = nil
        change(&made)
        return made
    }
}
