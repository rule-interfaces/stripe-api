public import Stripe_Types

extension Stripe.Path {
    public struct Climate: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var climate: Stripe.Path.Climate { .init(contract: contract) }
}
