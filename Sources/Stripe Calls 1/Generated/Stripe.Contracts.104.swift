public import Stripe_Types

extension Stripe.Path.Issuing {
    public struct Settlements: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Issuing {
    public var settlements: Stripe.Path.Issuing.Settlements { .init(contract: contract) }
}
