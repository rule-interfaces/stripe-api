public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.Tax {
    public struct Registrations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Tax {
    public var registrations: Stripe.Path.Tax.Registrations { .init(contract: contract) }
}

extension Stripe.Path.Tax.Registrations {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts8.Tax.Registrations.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Tax.Registrations.Reply.List {
        try await self.contract.tax.registrations.list(
            StripeContracts8.Tax.Registrations.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, status: status)
        )
    }

    public func create(
        activeFrom: StripeContracts8.Tax.Registrations.Request.Create.ActiveFrom,
        country: String,
        countryOptions: Stripe.Looped<StripeContracts8.Tax.Registrations.Request.Create.CountryOptions>,
        expand: [String]? = nil,
        expiresAt: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxRegistration {
        try await self.contract.tax.registrations.create(
            StripeContracts8.Tax.Registrations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Tax.Registrations.Request.Create(activeFrom: activeFrom, country: country, countryOptions: countryOptions, expand: expand, expiresAt: expiresAt)
        )
    }
}
