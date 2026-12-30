public import Stripe_Calls_1
import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe.Path.Product {
    public struct Feature: Sendable {
        package let contract: StripeContracts.API
        package let product: String
        package let id: String
    }
}

extension Stripe.Path.Product {
    public func feature(_ id: String) -> Stripe.Path.Product.Feature { .init(contract: contract, product: product, id: id) }
}

extension Stripe.Path.Product.Feature {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ProductFeature {
        try await self.contract.products.features.get(product: self.product, id: self.id, StripeContracts6.Products.Features.Request.GetQuery(expand: expand))
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedProductFeature { try await self.contract.products.features.delete(product: self.product, id: self.id) }
}
