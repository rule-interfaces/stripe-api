import Stripe
import Stripe_Test_Support
import Testing

@Suite
struct `Stripe.Subscription Tests` {
    static func subscription(_ quantities: [Int64?]) -> Stripe.Subscription {
        .invented(items: quantities.map { .invented(quantity: $0) })
    }

    @Test
    func `the seats of a subscription add up over its items`() throws {
        #expect(try Self.subscription([]).quantity == nil)
        #expect(try Self.subscription([2, nil, 3]).quantity == 5)
    }

    @Test
    func `the period ends with the last of its items`() {
        var subscription = Self.subscription([1, 1])
        subscription.items.data[0].currentPeriodEnd = 10
        subscription.items.data[1].currentPeriodEnd = 20
        #expect(subscription.period.end == 20)
    }

    @Test
    func `a subscription is active while it is active or in its trial, and in no other status`() {
        let all: [Stripe.Subscription.Status] = [.active, .trialing, .canceled, .incomplete, .incompleteExpired, .pastDue, .paused, .unpaid]
        #expect(all.filter(\.isActive) == [.active, .trialing])
    }
}
