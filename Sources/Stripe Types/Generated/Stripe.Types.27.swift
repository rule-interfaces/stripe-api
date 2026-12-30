public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotesResourceFromQuote: Hashable, Sendable, JSON.Coded {
        public var isRevision: Bool
        public var quote: Stripe.Expandable<Stripe.Quote>

        public init(isRevision: Bool, quote: Stripe.Expandable<Stripe.Quote>) {
            self.isRevision = isRevision
            self.quote = quote
        }
    }
}
