public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardholderIdDocument: Hashable, Sendable, JSON.Coded {
        public var back: Stripe.Expandable<Stripe.File>?
        public var front: Stripe.Expandable<Stripe.File>?

        public init(back: Stripe.Expandable<Stripe.File>? = nil, front: Stripe.Expandable<Stripe.File>? = nil) {
            self.back = back
            self.front = front
        }
    }
}
