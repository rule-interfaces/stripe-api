public import Stripe_Calls_1

extension Stripe.Path {
    public struct ThreeDSecure: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var threeDSecure: Stripe.Path.ThreeDSecure { .init(contract: contract) }
}
