import Stripe
import Testing

@Suite
struct `Stripe.Payout.Status Tests` {
    @Test
    func `a payout status is written as Stripe names it`() {
        let statuses: [Stripe.Payout.Status] = [.pending, .transit, .paid, .failed, .canceled]
        #expect(statuses.map(\.rawValue) == ["pending", "in_transit", "paid", "failed", "canceled"])
    }
}
