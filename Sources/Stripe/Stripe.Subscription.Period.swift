extension Stripe.Subscription {
    public struct Period: Hashable, Sendable {
        public var end: Int64?

        public init(end: Int64? = nil) {
            self.end = end
        }
    }
}
