public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Tax {
    public struct Locations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Tax {
    public var locations: Stripe.Path.Tax.Locations { .init(contract: contract) }
}

extension Stripe.Path.Tax.Locations {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Tax.Locations.Reply.List {
        try await self.contract.tax.locations.list(StripeContracts8.Tax.Locations.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }

    public func create(
        address: StripeContracts8.Tax.Locations.Request.Create.Address,
        description: String? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TaxLocation {
        try await self.contract.tax.locations.create(
            StripeContracts8.Tax.Locations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Tax.Locations.Request.Create(address: address, description: description, expand: expand)
        )
    }
}
