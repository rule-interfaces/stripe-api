public import Stripe

extension Stripe.Refund {
    public static func invented(_ id: String = "re_test_1", status: String? = "succeeded", charge: Stripe.Expandable<Stripe.Charge>? = nil, intent: String? = nil) -> Self {
        var made: Self = Stripe.Example.made(as: .refund)
        made.id = id
        made.status = status
        made.charge = charge
        made.currency = Stripe.currency(.eur)
        made.paymentIntent = intent.map { .id($0) }
        return made
    }
}
