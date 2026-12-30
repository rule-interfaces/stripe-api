public import Stripe_Types

extension Stripe.Path {
    public struct Apps: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var apps: Stripe.Path.Apps { .init(contract: contract) }
}
