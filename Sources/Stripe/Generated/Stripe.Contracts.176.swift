public import Stripe_Calls_1
public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Product {
    public struct Features: Sendable {
        package let contract: StripeContracts.API
        package let product: String
    }
}

extension Stripe.Path.Product {
    public var features: Stripe.Path.Product.Features { .init(contract: contract, product: product) }
}

extension Stripe.Path.Product.Features {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Products.Features.Reply.List {
        try await self.contract.products.features.list(
            product: self.product,
            StripeContracts6.Products.Features.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(entitlementFeature: String, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.ProductFeature {
        try await self.contract.products.features.create(
            product: self.product,
            StripeContracts6.Products.Features.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Products.Features.Request.Create(entitlementFeature: entitlementFeature, expand: expand)
        )
    }
}
