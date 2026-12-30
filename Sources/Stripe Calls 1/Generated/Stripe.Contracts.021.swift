public import Stripe_Types

extension Stripe.Path {
    public struct Billing: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var billing: Stripe.Path.Billing { .init(contract: contract) }
}
