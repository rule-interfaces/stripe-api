public import Stripe

extension Stripe.Dispute {
    public static func invented(_ id: String = "dp_test_1", charge: String = "ch_test_1", intent: String? = nil) -> Self {
        var made: Self = Stripe.Example.made(#"{"charge":"ch_test_1"}"#, as: .dispute)
        made.id = id
        made.charge = .id(charge)
        made.currency = Stripe.currency(.eur)
        made.paymentIntent = intent.map { .id($0) }
        return made
    }
}
