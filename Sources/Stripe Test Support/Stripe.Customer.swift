public import Stripe

extension Stripe.Customer {
    public static func invented(_ id: String = "cus_test_1", balance: Int64? = nil, metadata: [String: String]? = nil, defaultPaymentMethod: String? = nil) -> Self {
        var made: Self = Stripe.Example.made(as: .customer)
        made.id = id
        made.balance = balance
        made.metadata = metadata
        made.invoiceSettings = defaultPaymentMethod.map { .init(defaultPaymentMethod: .id($0)) }
        return made
    }
}
