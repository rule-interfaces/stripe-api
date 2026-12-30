public import Stripe_Types

extension Stripe.Path {
    public struct Tax: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var tax: Stripe.Path.Tax { .init(contract: contract) }
}
