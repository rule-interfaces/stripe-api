public import Stripe

extension Stripe.Account {
    public static func invented(_ id: String = "acct_test_1", payable: Bool? = nil) -> Self {
        var made: Self = Stripe.Example.made(as: .account)
        made.id = id
        made.payoutsEnabled = payable
        return made
    }
}
