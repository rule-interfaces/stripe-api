extension Stripe.Subscription.Status {
    public var isActive: Bool {
        self == .active || self == .trialing
    }
}
