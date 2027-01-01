import Stripe
import Stripe_Test_Support
import Testing

@Suite
struct `Stripe.Mode Tests` {
    @Test
    func `the mode is read from the prefix of a session's id and of a server key, and from an object`() {
        #expect(Stripe.Mode(session: "cs_live_a1") == .live)
        #expect(Stripe.Mode(session: "cs_test_a1") == .test)
        #expect(Stripe.Mode(session: "pi_1") == nil)
        #expect(["sk_live_x", "rk_live_x", "sk_test_x", "rk_test_x", "pk_live_x"].map { Stripe.Mode(key: $0) } == [.live, .live, .test, .test, nil])
        var session = Stripe.CheckoutSession.invented(1)
        session.livemode = true
        #expect(Stripe.Mode(session) == .live)
        session.livemode = false
        #expect(Stripe.Mode(session) == .test)
    }
}
