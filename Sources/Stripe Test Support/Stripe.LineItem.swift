public import Stripe

extension Stripe.LineItem {
    public static func invented(_ id: String = "il_test_1", amount: Int64 = 0, description: String? = nil, quantity: Int64? = 1) -> Self {
        var made: Self = Stripe.Example.made(as: .lineItem)
        made.id = id
        made.amount = amount
        made.currency = Stripe.currency(.eur)
        made.description = description
        made.quantity = quantity
        return made
    }
}
