import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.ProductCatalog {
    public struct TrialOffer: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.ProductCatalog {
    public func trialOffer(_ id: String) -> Stripe.Path.ProductCatalog.TrialOffer { .init(contract: contract, id: id) }
}

extension Stripe.Path.ProductCatalog.TrialOffer {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ProductCatalogTrialOffer {
        try await self.contract.productCatalog.trialOffers.get(id: self.id, StripeContracts6.ProductCatalog.TrialOffers.Request.GetQuery(expand: expand))
    }

    public func update(active: Bool? = nil, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.ProductCatalogTrialOffer {
        try await self.contract.productCatalog.trialOffers.update(
            id: self.id,
            StripeContracts6.ProductCatalog.TrialOffers.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.ProductCatalog.TrialOffers.Request.Update(active: active, expand: expand)
        )
    }
}
