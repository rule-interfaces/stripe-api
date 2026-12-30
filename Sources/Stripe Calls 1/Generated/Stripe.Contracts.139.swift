public import Stripe_Types

extension Stripe.Path {
    public struct Radar: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var radar: Stripe.Path.Radar { .init(contract: contract) }
}
