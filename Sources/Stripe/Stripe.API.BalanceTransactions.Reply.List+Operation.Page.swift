public import Operation
public import Operation_Walk

extension Stripe.API.BalanceTransactions.Reply.List: Operation.Page {
    public var elements: [Stripe.BalanceTransaction] { data }

    public func next(after query: Stripe.API.BalanceTransactions.Request.ListQuery) -> Stripe.API.BalanceTransactions.Request.ListQuery? {
        guard hasMore, let last = data.last else { return nil }
        var query = query
        query.startingAfter = last.id
        return query
    }
}
