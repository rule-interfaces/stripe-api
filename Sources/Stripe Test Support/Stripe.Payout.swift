public import Stripe

extension Stripe.Payout {
    public static func invented(_ id: String = "po_test_1", amount: Int64 = 0, status: String = "paid", arrival: Int64 = 0) -> Self {
        var made: Self = Stripe.Example.made(as: .payout)
        made.id = id
        made.amount = amount
        made.status = status
        made.arrivalDate = arrival
        made.currency = Stripe.currency(.eur)
        return made
    }
}
