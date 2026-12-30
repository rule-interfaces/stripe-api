import Stripe
import Testing

@Suite
struct `Stripe.Mode Tests` {
    @Test
    func `the mode is read from the prefix of a session's id and of a server key, and from an object`() {
        #expect(Stripe.Mode(session: "cs_live_a1") == .live)
        #expect(Stripe.Mode(session: "cs_test_a1") == .test)
        #expect(Stripe.Mode(session: "pi_1") == nil)
        #expect(["sk_live_x", "rk_live_x", "sk_test_x", "rk_test_x", "pk_live_x"].map { Stripe.Mode(key: $0) } == [.live, .live, .test, .test, nil])
        #expect([true, false].map { Stripe.Mode(livemode: $0) } == [.live, .test])
    }
}
