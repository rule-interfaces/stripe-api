public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path.ProductCatalog {
    public struct TrialOffers: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.ProductCatalog {
    public var trialOffers: Stripe.Path.ProductCatalog.TrialOffers { .init(contract: contract) }
}

extension Stripe.Path.ProductCatalog.TrialOffers {
    public func list(
        active: Bool? = nil,
        created: StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        prices: [String]? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.ProductCatalog.TrialOffers.Reply.List {
        try await self.contract.productCatalog.trialOffers.list(
            StripeContracts6.ProductCatalog.TrialOffers.Request.ListQuery(
                active: active,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                prices: prices,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        duration: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.Duration,
        endBehavior: StripeContracts6.ProductCatalog.TrialOffers.Request.Create.EndBehavior,
        price: String,
        active: Bool? = nil,
        expand: [String]? = nil,
        nickname: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ProductCatalogTrialOffer {
        try await self.contract.productCatalog.trialOffers.create(
            StripeContracts6.ProductCatalog.TrialOffers.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.ProductCatalog.TrialOffers.Request.Create(duration: duration, endBehavior: endBehavior, price: price, active: active, expand: expand, nickname: nickname)
        )
    }
}
