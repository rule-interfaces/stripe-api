public import Operation
public import Operation_Walk

extension Stripe.API.Checkout.Sessions.Reply.List: Operation.Page {
    public var elements: [Stripe.CheckoutSession] { data }

    public func next(after query: Stripe.API.Checkout.Sessions.Request.ListQuery) -> Stripe.API.Checkout.Sessions.Request.ListQuery? {
        guard hasMore, let last = data.last else { return nil }
        var query = query
        query.startingAfter = last.id
        return query
    }
}
