public import Operation
public import Operation_Walk

extension Stripe.API.Payouts.Reply.List: Operation.Page {
    public var elements: [Stripe.Payout] { data }

    public func next(after query: Stripe.API.Payouts.Request.ListQuery) -> Stripe.API.Payouts.Request.ListQuery? {
        guard hasMore, let last = data.last else { return nil }
        var query = query
        query.startingAfter = last.id
        return query
    }
}
