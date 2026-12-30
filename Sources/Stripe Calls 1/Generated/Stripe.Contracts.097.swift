public import Stripe_Types

extension Stripe.Path {
    public struct Issuing: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var issuing: Stripe.Path.Issuing { .init(contract: contract) }
}
