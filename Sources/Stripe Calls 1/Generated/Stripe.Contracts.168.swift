public import Stripe_Types

extension Stripe.Path.Tax {
    public struct Associations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Tax {
    public var associations: Stripe.Path.Tax.Associations { .init(contract: contract) }
}
