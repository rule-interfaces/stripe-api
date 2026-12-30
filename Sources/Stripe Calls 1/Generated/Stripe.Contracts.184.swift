public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct TaxIds: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var taxIds: Stripe.Path.TaxIds { .init(contract: contract) }
}

extension Stripe.Path.TaxIds {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        owner: StripeContracts8.TaxIds.Request.ListQuery.Owner? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.TaxIds.Reply.List {
        try await self.contract.taxIds.list(StripeContracts8.TaxIds.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, owner: owner, startingAfter: startingAfter))
    }

    public func create(
        type: StripeContracts8.TaxIds.Request.Create.TypeValue,
        value: String,
        expand: [String]? = nil,
        owner: StripeContracts8.TaxIds.Request.Create.Owner? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxId {
        try await self.contract.taxIds.create(
            StripeContracts8.TaxIds.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.TaxIds.Request.Create(type: type, value: value, expand: expand, owner: owner)
        )
    }
}
