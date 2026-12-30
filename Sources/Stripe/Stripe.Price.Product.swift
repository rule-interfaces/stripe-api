extension Stripe.Price.Product {
    public var id: String? {
        switch self {
        case .text(let id): id
        case .product(let product): product.id
        case .deletedProduct(let product): product.id
        case .other: nil
        }
    }
}
