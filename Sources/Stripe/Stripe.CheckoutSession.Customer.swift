extension Stripe.CheckoutSession.Customer {
    public var id: String? {
        switch self {
        case .text(let id): id
        case .customer(let customer): customer.id
        case .deletedCustomer(let customer): customer.id
        case .other: nil
        }
    }
}
