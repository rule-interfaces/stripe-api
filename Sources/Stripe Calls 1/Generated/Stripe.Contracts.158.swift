public import Stripe_Types

extension Stripe.Path.Sigma {
    public struct SavedQueries: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Sigma {
    public var savedQueries: Stripe.Path.Sigma.SavedQueries { .init(contract: contract) }
}
