public import Stripe_Types

extension Stripe.Path {
    public struct Sigma: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var sigma: Stripe.Path.Sigma { .init(contract: contract) }
}
