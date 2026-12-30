public import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Issuing {
    public struct PersonalizationDesigns: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Issuing {
    public var personalizationDesigns: Stripe.Path.Issuing.PersonalizationDesigns { .init(contract: contract) }
}

extension Stripe.Path.Issuing.PersonalizationDesigns {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        lookupKeys: [String]? = nil,
        preferences: StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery.Preferences? = nil,
        startingAfter: String? = nil,
        status: StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.Issuing.PersonalizationDesigns.Reply.List {
        try await self.contract.issuing.personalizationDesigns.list(
            StripeContracts5.Issuing.PersonalizationDesigns.Request.ListQuery(
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                lookupKeys: lookupKeys,
                preferences: preferences,
                startingAfter: startingAfter,
                status: status
            )
        )
    }

    public func create(
        physicalBundle: String,
        cardLogo: String? = nil,
        carrierText: StripeContracts5.Issuing.PersonalizationDesigns.Request.Create.CarrierText? = nil,
        expand: [String]? = nil,
        lookupKey: String? = nil,
        metadata: [String: String]? = nil,
        name: String? = nil,
        preferences: StripeContracts5.Issuing.PersonalizationDesigns.Request.Create.Preferences? = nil,
        transferLookupKey: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.IssuingPersonalizationDesign {
        try await self.contract.issuing.personalizationDesigns.create(
            StripeContracts5.Issuing.PersonalizationDesigns.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.Issuing.PersonalizationDesigns.Request.Create(
                physicalBundle: physicalBundle,
                cardLogo: cardLogo,
                carrierText: carrierText,
                expand: expand,
                lookupKey: lookupKey,
                metadata: metadata,
                name: name,
                preferences: preferences,
                transferLookupKey: transferLookupKey
            )
        )
    }
}
