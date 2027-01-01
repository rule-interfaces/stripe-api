public import Stripe

extension Stripe.Charge {
    public static func invented(_ id: String = "ch_test_1", change: (inout Self) -> Void = { _ in }) -> Self {
        var made: Self = Stripe.Example.made(as: .charge)
        made.id = id
        made.refunded = false
        made.disputed = false
        made.currency = Stripe.currency(.eur)
        change(&made)
        return made
    }
}
