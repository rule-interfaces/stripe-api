extension Stripe.Payout.Page: Stripe.Paging {
    public func after(_ id: Stripe.Identifier<Stripe.Payout>) -> Self {
        Self(limit: limit, startingAfter: id, status: status, arrivalDate: arrivalDate)
    }
}
