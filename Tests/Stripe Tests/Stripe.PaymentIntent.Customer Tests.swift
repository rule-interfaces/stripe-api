import JSON
import Stripe
import Stripe_Test_Support
import Testing

@Suite
struct `Stripe.PaymentIntent.Customer Tests` {
    @Test
    func `the id of a payment intent's customer is read from its id, the object or a deleted one, and from nothing else`() {
        let customers: [Stripe.PaymentIntent.Customer] = [
            .text("cus_1"), .customer(.invented("cus_2")), .deletedCustomer(.init(id: "cus_3")), .other(.null),
        ]
        #expect(customers.map(\.id) == ["cus_1", "cus_2", "cus_3", nil])
    }
}
