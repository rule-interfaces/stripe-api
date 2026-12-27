public import Stripe

extension Stripe.Payouts {
    public static func holding(_ payouts: [Stripe.Payout]) -> Self {
        Self(list: { input throws(Stripe.Failure) in
            let page = input.page
            let asked = payouts.filter { payout in
                page.status.map { $0 == payout.status } ?? true
                    && page.arrivalDate?.gte.map { $0 <= payout.arrivalDate } ?? true
                    && page.arrivalDate?.lt.map { payout.arrivalDate < $0 } ?? true
            }
            let start = page.startingAfter.flatMap { after in asked.firstIndex { $0.id == after }.map { $0 + 1 } } ?? 0
            let rest = asked[start...]
            let count = Int(clamping: page.limit ?? 10)
            return Stripe.List(data: Array(rest.prefix(count)), hasMore: rest.count > count)
        })
    }
}
