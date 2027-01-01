extension Stripe {
    @frozen public enum Mode: String, Hashable, Sendable, CaseIterable {
        case live
        case test
    }
}

extension Stripe.Mode {
    public init(_ event: Stripe.Event) {
        self = event.livemode ? .live : .test
    }

    public init(_ session: Stripe.CheckoutSession) {
        self = session.livemode ? .live : .test
    }

    public init?(key: String) {
        if key.hasPrefix("sk_live_") || key.hasPrefix("rk_live_") {
            self = .live
        } else if key.hasPrefix("sk_test_") || key.hasPrefix("rk_test_") {
            self = .test
        } else {
            return nil
        }
    }

    public init?(session id: String) {
        if id.hasPrefix("cs_live_") {
            self = .live
        } else if id.hasPrefix("cs_test_") {
            self = .test
        } else {
            return nil
        }
    }
}
