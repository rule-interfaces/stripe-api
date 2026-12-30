public import Operation
public import Operation_Walk

extension Stripe.API.Refunds.Reply.List: Operation.Page {
    public var elements: [Stripe.Refund] { data }

    public func next(after query: Stripe.API.Refunds.Request.ListQuery) -> Stripe.API.Refunds.Request.ListQuery? {
        guard hasMore, let last = data.last else { return nil }
        var query = query
        query.startingAfter = last.id
        return query
    }
}
