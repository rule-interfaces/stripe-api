public import Stripe

extension Stripe.Charge {
    public static func invented(_ id: String = "ch_test_1", refunded: Bool = false, disputed: Bool = false) -> Self {
        var made: Self = Stripe.Example.made(as: .charge)
        made.id = id
        made.refunded = refunded
        made.disputed = disputed
        made.currency = Stripe.currency(.eur)
        return made
    }
}
