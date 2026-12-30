public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path {
    public struct TaxRates: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var taxRates: Stripe.Path.TaxRates { .init(contract: contract) }
}

extension Stripe.Path.TaxRates {
    public func list(
        active: Bool? = nil,
        created: StripeContracts8.TaxRates.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        inclusive: Bool? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.TaxRates.Reply.List {
        try await self.contract.taxRates.list(
            StripeContracts8.TaxRates.Request.ListQuery(active: active, created: created, endingBefore: endingBefore, expand: expand, inclusive: inclusive, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        displayName: String,
        inclusive: Bool,
        percentage: Double,
        active: Bool? = nil,
        country: String? = nil,
        description: String? = nil,
        expand: [String]? = nil,
        jurisdiction: String? = nil,
        metadata: [String: String]? = nil,
        state: String? = nil,
        taxType: StripeContracts8.TaxRates.Request.Create.TaxType? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxRate {
        try await self.contract.taxRates.create(
            StripeContracts8.TaxRates.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.TaxRates.Request.Create(
                displayName: displayName,
                inclusive: inclusive,
                percentage: percentage,
                active: active,
                country: country,
                description: description,
                expand: expand,
                jurisdiction: jurisdiction,
                metadata: metadata,
                state: state,
                taxType: taxType
            )
        )
    }
}
