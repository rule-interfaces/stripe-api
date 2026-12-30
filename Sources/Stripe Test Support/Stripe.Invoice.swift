public import Stripe

extension Stripe.Invoice {
    public static func invented(_ id: String = "in_test_1", status: Status = .open, customer: String = "cus_test_1", total: Int64 = 0) -> Self {
        var made: Self = Stripe.Example.made(as: .invoice)
        made.id = id
        made.status = status
        made.customer = .text(customer)
        made.total = total
        made.amountDue = total
        made.amountPaid = status == .paid ? total : 0
        made.currency = Stripe.currency(.eur)
        return made
    }
}
