public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Issuing {
    public struct Cards: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Issuing {
    public var cards: Stripe.Path.Issuing.Cards { .init(contract: contract) }
}

extension Stripe.Path.Issuing.Cards {
    public func list(
        cardholder: String? = nil,
        created: StripeContracts5.Issuing.Cards.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expMonth: Int64? = nil,
        expYear: Int64? = nil,
        expand: [String]? = nil,
        last4: String? = nil,
        limit: Int64? = nil,
        personalizationDesign: String? = nil,
        startingAfter: String? = nil,
        status: StripeContracts5.Issuing.Cards.Request.ListQuery.Status? = nil,
        type: StripeContracts5.Issuing.Cards.Request.ListQuery.TypeValue? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.Issuing.Cards.Reply.List {
        try await self.contract.issuing.cards.list(
            StripeContracts5.Issuing.Cards.Request.ListQuery(
                cardholder: cardholder,
                created: created,
                endingBefore: endingBefore,
                expMonth: expMonth,
                expYear: expYear,
                expand: expand,
                last4: last4,
                limit: limit,
                personalizationDesign: personalizationDesign,
                startingAfter: startingAfter,
                status: status,
                type: type
            )
        )
    }

    public func create(
        currency: String,
        type: StripeContracts5.Issuing.Cards.Request.Create.TypeValue,
        cardholder: String? = nil,
        expMonth: Int64? = nil,
        expYear: Int64? = nil,
        expand: [String]? = nil,
        financialAccount: String? = nil,
        lifecycleControls: StripeContracts5.Issuing.Cards.Request.Create.LifecycleControls? = nil,
        metadata: [String: String]? = nil,
        personalizationDesign: String? = nil,
        pin: StripeContracts5.Issuing.Cards.Request.Create.Pin? = nil,
        replacementFor: String? = nil,
        replacementReason: StripeContracts5.Issuing.Cards.Request.Create.ReplacementReason? = nil,
        secondLine: Stripe.Change<String>? = nil,
        shipping: StripeContracts5.Issuing.Cards.Request.Create.Shipping? = nil,
        spendingControls: StripeContracts5.Issuing.Cards.Request.Create.SpendingControls? = nil,
        status: StripeContracts5.Issuing.Cards.Request.Create.Status? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingCard {
        try await self.contract.issuing.cards.create(
            StripeContracts5.Issuing.Cards.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.Cards.Request.Create(
                currency: currency,
                type: type,
                cardholder: cardholder,
                expMonth: expMonth,
                expYear: expYear,
                expand: expand,
                financialAccount: financialAccount,
                lifecycleControls: lifecycleControls,
                metadata: metadata,
                personalizationDesign: personalizationDesign,
                pin: pin,
                replacementFor: replacementFor,
                replacementReason: replacementReason,
                secondLine: secondLine,
                shipping: shipping,
                spendingControls: spendingControls,
                status: status
            )
        )
    }
}
