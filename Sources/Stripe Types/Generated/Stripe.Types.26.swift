public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotesResourceComputed: Hashable, Sendable, JSON.Coded {
        public var upfront: Stripe.QuotesResourceUpfront
        public var recurring: Stripe.QuotesResourceRecurring?

        public init(upfront: Stripe.QuotesResourceUpfront, recurring: Stripe.QuotesResourceRecurring? = nil) {
            self.upfront = upfront
            self.recurring = recurring
        }
    }
}
