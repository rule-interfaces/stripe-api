public import Stripe_Types

extension Stripe.Path {
    public struct Forwarding: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var forwarding: Stripe.Path.Forwarding { .init(contract: contract) }
}
