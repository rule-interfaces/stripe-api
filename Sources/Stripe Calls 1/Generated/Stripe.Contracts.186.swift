public import Stripe_Types

extension Stripe.Path {
    public struct Terminal: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var terminal: Stripe.Path.Terminal { .init(contract: contract) }
}
