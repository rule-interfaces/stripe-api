extension Stripe.Webhook {
    @frozen public enum Failure: Swift.Error, Hashable {
        case missing
        case mismatch
        case stale
        case unreadable
    }
}
