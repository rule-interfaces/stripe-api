public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.Entitlements {
    public struct Features: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Entitlements {
    public var features: Stripe.Path.Entitlements.Features { .init(contract: contract) }
}

extension Stripe.Path.Entitlements.Features {
    public func list(
        archived: Bool? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        lookupKey: String? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Entitlements.Features.Reply.List {
        try await self.contract.entitlements.features.list(
            StripeContracts4.Entitlements.Features.Request.ListQuery(archived: archived, endingBefore: endingBefore, expand: expand, limit: limit, lookupKey: lookupKey, startingAfter: startingAfter)
        )
    }

    public func create(
        lookupKey: String,
        name: String,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.EntitlementsFeature {
        try await self.contract.entitlements.features.create(
            StripeContracts4.Entitlements.Features.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Entitlements.Features.Request.Create(lookupKey: lookupKey, name: name, expand: expand, metadata: metadata)
        )
    }
}
