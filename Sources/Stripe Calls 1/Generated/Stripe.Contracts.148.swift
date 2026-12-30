public import Stripe_Types

extension Stripe.Path {
    public struct Reporting: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var reporting: Stripe.Path.Reporting { .init(contract: contract) }
}
