public import Stripe

extension Stripe.Account {
    public static func invented(_ id: String = "acct_test_1", change: (inout Self) -> Void = { _ in }) -> Self {
        var made: Self = Stripe.Example.made(as: .account)
        made.id = id
        made.payoutsEnabled = nil
        change(&made)
        return made
    }
}
