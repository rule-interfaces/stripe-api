public import Stripe_Types

extension Stripe.Path {
    public struct Entitlements: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var entitlements: Stripe.Path.Entitlements { .init(contract: contract) }
}
