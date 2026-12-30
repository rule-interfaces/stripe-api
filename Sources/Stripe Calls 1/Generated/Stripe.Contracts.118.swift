public import Stripe_Types

extension Stripe.Path {
    public struct Mandates: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var mandates: Stripe.Path.Mandates { .init(contract: contract) }
}
