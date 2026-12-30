public import Stripe

extension Stripe.BalanceTransaction {
    public static func invented(_ id: String = "txn_test_1", type: TypeValue = .charge, net: Int64 = 0, source: Source? = nil) -> Self {
        var made: Self = Stripe.Example.made(as: .balanceTransaction)
        made.id = id
        made.type = type
        made.net = net
        made.currency = Stripe.currency(.eur)
        made.source = source
        return made
    }
}
