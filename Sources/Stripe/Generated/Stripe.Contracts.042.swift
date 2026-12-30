public import Stripe_Calls_1

extension Stripe.Path.V2 {
    public struct Core: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2 {
    public var core: Stripe.Path.V2.Core { .init(contract: contract) }
}
