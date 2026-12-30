import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.TestHelpers.Issuing.Card.Shipping {
    public struct Ship: Sendable {
        package let contract: StripeContracts.API
        package let card: String
    }
}

extension Stripe.Path.TestHelpers.Issuing.Card.Shipping {
    public var ship: Stripe.Path.TestHelpers.Issuing.Card.Shipping.Ship { .init(contract: contract, card: card) }
}

extension Stripe.Path.TestHelpers.Issuing.Card.Shipping.Ship {
    public func create(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.IssuingCard {
        try await self.contract.testHelpers.issuing.cards.shipping.ship.create(
            card: self.card,
            StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Ship.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.TestHelpers.Issuing.Cards.Shipping.Ship.Request.Create(expand: expand)
        )
    }
}
