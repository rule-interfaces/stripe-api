public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsMobilepay: Hashable, Sendable, JSON.Coded {
        public var card: Stripe.InternalCard?

        public init(card: Stripe.InternalCard? = nil) {
            self.card = card
        }
    }
}
