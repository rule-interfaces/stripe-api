public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeAppeal: Hashable, Sendable, JSON.Coded {
        public var card: Stripe.DisputeAppealCard?

        public init(card: Stripe.DisputeAppealCard? = nil) {
            self.card = card
        }
    }
}
