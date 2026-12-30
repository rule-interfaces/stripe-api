public import Stripe_Types

extension Stripe.Path {
    public struct ApplePay: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var applePay: Stripe.Path.ApplePay { .init(contract: contract) }
}
