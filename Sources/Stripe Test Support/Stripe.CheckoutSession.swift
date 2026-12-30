public import Stripe

extension Stripe.CheckoutSession {
    public static func invented(_ number: Cardinal) -> Self {
        var made: Self = Stripe.Example.made(as: .checkoutSession)
        made.id = "cs_test_\(number)"
        made.created = 1_765_400_000 + Int64(Int(clamping: number))
        made.mode = .payment
        made.status = .complete
        made.paymentStatus = .paid
        made.metadata = ["order": "\(number)"]
        return made
    }
}
