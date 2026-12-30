public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Issuing {
    public struct Card: Sendable {
        package let contract: StripeContracts.API
        package let card: String
    }
}

extension Stripe.Path.Issuing {
    public func card(_ card: String) -> Stripe.Path.Issuing.Card { .init(contract: contract, card: card) }
}

extension Stripe.Path.Issuing.Card {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IssuingCard {
        try await self.contract.issuing.cards.get(card: self.card, StripeContracts5.Issuing.Cards.Request.GetQuery(expand: expand))
    }

    public func update(
        cancellationReason: StripeContracts5.Issuing.Cards.Request.Update.CancellationReason? = nil,
        expand: [String]? = nil,
        financialAccount: String? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        personalizationDesign: String? = nil,
        pin: StripeContracts5.Issuing.Cards.Request.Update.Pin? = nil,
        shipping: StripeContracts5.Issuing.Cards.Request.Update.Shipping? = nil,
        spendingControls: StripeContracts5.Issuing.Cards.Request.Update.SpendingControls? = nil,
        status: StripeContracts5.Issuing.Cards.Request.Update.Status? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingCard {
        try await self.contract.issuing.cards.update(
            card: self.card,
            StripeContracts5.Issuing.Cards.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Cards.Request.Update(
                cancellationReason: cancellationReason,
                expand: expand,
                financialAccount: financialAccount,
                metadata: metadata,
                personalizationDesign: personalizationDesign,
                pin: pin,
                shipping: shipping,
                spendingControls: spendingControls,
                status: status
            )
        )
    }
}
