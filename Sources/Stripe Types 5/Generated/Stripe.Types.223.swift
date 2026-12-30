public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceRecurring: Hashable, Sendable, JSON.Coded {
        public var expiry: Stripe.ThreeDSecureStandaloneResourceExpiry
        public let interval: Stripe.ThreeDSecureStandaloneResourceRecurring.Interval
        public var intervalCount: Int64
        public var amount: Int64?

        public init(expiry: Stripe.ThreeDSecureStandaloneResourceExpiry, intervalCount: Int64, amount: Int64? = nil) {
            self.expiry = expiry
            self.intervalCount = intervalCount
            self.amount = amount
            self.interval = .day
        }

        private init(expiry: Stripe.ThreeDSecureStandaloneResourceExpiry, interval: Stripe.ThreeDSecureStandaloneResourceRecurring.Interval, intervalCount: Int64, amount: Int64?) {
            self.expiry = expiry
            self.interval = interval
            self.intervalCount = intervalCount
            self.amount = amount
        }
    }
}

extension Stripe.ThreeDSecureStandaloneResourceRecurring.Interval {
    public var description: String { rawValue }
}

extension Stripe.ThreeDSecureStandaloneResourceRecurring {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day
    }
}
