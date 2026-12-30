public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesResourceStatusDetails: Hashable, Sendable, JSON.Coded {
        public var uncollectible: Stripe.InvoicesResourceUncollectibleStatusDetails?

        public init(uncollectible: Stripe.InvoicesResourceUncollectibleStatusDetails? = nil) {
            self.uncollectible = uncollectible
        }
    }
}
