public import Stripe_Types

extension Stripe.Path.TestHelpers.Issuing.Card {
    public struct Shipping: Sendable {
        package let contract: StripeContracts.API
        package let card: String
    }
}

extension Stripe.Path.TestHelpers.Issuing.Card {
    public var shipping: Stripe.Path.TestHelpers.Issuing.Card.Shipping { .init(contract: contract, card: card) }
}
