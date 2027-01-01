import JSON
import Stripe
import Stripe_Test_Support
import Testing

@Suite
struct `Stripe.Price.Product Tests` {
    @Test
    func `the id of a price's product is read from its id, the object or a deleted one, and from nothing else`() {
        let product = Stripe.Product(
            active: true,
            created: 0,
            id: "prod_2",
            images: [],
            livemode: false,
            marketingFeatures: [],
            metadata: [:],
            name: "Plan",
            updated: 0
        )
        let products: [Stripe.Price.Product] = [.text("prod_1"), .product(product), .deletedProduct(.init(id: "prod_3")), .other(.null)]
        #expect(products.map(\.id) == ["prod_1", "prod_2", "prod_3", nil])
    }
}
