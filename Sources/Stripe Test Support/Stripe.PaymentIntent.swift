public import Stripe

extension Stripe.PaymentIntent {
    public static func invented(_ id: String = "pi_test_1", status: Status = .succeeded) -> Self {
        var made: Self = Stripe.Example.made(as: .paymentIntent)
        made.id = id
        made.created = 1_765_400_000
        made.status = status
        return made
    }
}
