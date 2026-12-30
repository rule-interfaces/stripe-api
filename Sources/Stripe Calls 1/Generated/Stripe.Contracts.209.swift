public import Stripe_Types

extension Stripe.Path.TestHelpers.Issuing {
    public struct Cards: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.TestHelpers.Issuing {
    public var cards: Stripe.Path.TestHelpers.Issuing.Cards { .init(contract: contract) }
}
