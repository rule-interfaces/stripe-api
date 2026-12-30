public import Stripe_Types

extension Stripe.Path {
    public struct Checkout: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var checkout: Stripe.Path.Checkout { .init(contract: contract) }
}
