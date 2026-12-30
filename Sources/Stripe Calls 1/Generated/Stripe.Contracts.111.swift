public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Issuing {
    public struct PersonalizationDesign: Sendable {
        package let contract: StripeContracts.API
        package let personalizationDesign: String
    }
}

extension Stripe.Path.Issuing {
    public func personalizationDesign(_ personalizationDesign: String) -> Stripe.Path.Issuing.PersonalizationDesign { .init(contract: contract, personalizationDesign: personalizationDesign) }
}

extension Stripe.Path.Issuing.PersonalizationDesign {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign {
        try await self.contract.issuing.personalizationDesigns.get(personalizationDesign: self.personalizationDesign, StripeContracts5.Issuing.PersonalizationDesigns.Request.GetQuery(expand: expand))
    }

    public func update(
        cardLogo: Stripe.Change<String>? = nil,
        carrierText: Stripe.Change<StripeContracts5.Issuing.PersonalizationDesigns.Request.Update.CarrierText>? = nil,
        expand: [String]? = nil,
        lookupKey: Stripe.Change<String>? = nil,
        metadata: [String: String]? = nil,
        name: Stripe.Change<String>? = nil,
        physicalBundle: String? = nil,
        preferences: StripeContracts5.Issuing.PersonalizationDesigns.Request.Update.Preferences? = nil,
        transferLookupKey: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign {
        try await self.contract.issuing.personalizationDesigns.update(
            personalizationDesign: self.personalizationDesign,
            StripeContracts5.Issuing.PersonalizationDesigns.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.PersonalizationDesigns.Request.Update(
                cardLogo: cardLogo,
                carrierText: carrierText,
                expand: expand,
                lookupKey: lookupKey,
                metadata: metadata,
                name: name,
                physicalBundle: physicalBundle,
                preferences: preferences,
                transferLookupKey: transferLookupKey
            )
        )
    }
}
