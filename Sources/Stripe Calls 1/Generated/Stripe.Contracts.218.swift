public import Stripe_Types

extension Stripe.Path.TestHelpers.Issuing {
    public struct Card: Sendable {
        package let contract: StripeContracts.API
        package let card: String
    }
}

extension Stripe.Path.TestHelpers.Issuing {
    public func card(_ card: String) -> Stripe.Path.TestHelpers.Issuing.Card { .init(contract: contract, card: card) }
}
