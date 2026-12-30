public import Operation
public import Operation_Walk

extension Stripe.API.Disputes.Reply.List: Operation.Page {
    public var elements: [Stripe.Dispute] { data }

    public func next(after query: Stripe.API.Disputes.Request.ListQuery) -> Stripe.API.Disputes.Request.ListQuery? {
        guard hasMore, let last = data.last else { return nil }
        var query = query
        query.startingAfter = last.id
        return query
    }
}
