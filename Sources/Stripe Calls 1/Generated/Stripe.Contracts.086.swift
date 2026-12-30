public import Stripe_Types

extension Stripe.Path {
    public struct Identity: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var identity: Stripe.Path.Identity { .init(contract: contract) }
}
