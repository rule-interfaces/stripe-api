public import Stripe

extension Stripe.PaymentMethod {
    public static func invented(_ id: String = "pm_test_1", last4: String = "4242", customer: String? = nil) -> Self {
        var made: Self = Stripe.Example.made(as: .paymentMethod)
        var card: Stripe.PaymentMethodCard = Stripe.Example.made(as: .paymentMethodCard)
        card.brand = "visa"
        card.last4 = last4
        card.expMonth = 8
        card.expYear = 2_026
        made.id = id
        made.type = .card
        made.card = card
        made.customer = customer.map { .id($0) }
        return made
    }
}
