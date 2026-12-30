import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.Entitlements {
    public struct Feature: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Entitlements {
    public func feature(_ id: String) -> Stripe.Path.Entitlements.Feature { .init(contract: contract, id: id) }
}

extension Stripe.Path.Entitlements.Feature {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.EntitlementsFeature {
        try await self.contract.entitlements.features.get(id: self.id, StripeContracts4.Entitlements.Features.Request.GetQuery(expand: expand))
    }

    public func update(
        active: Bool? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        name: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.EntitlementsFeature {
        try await self.contract.entitlements.features.update(
            id: self.id,
            StripeContracts4.Entitlements.Features.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Entitlements.Features.Request.Update(active: active, expand: expand, metadata: metadata, name: name)
        )
    }
}
