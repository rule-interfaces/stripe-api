import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Climate {
    public struct Product: Sendable {
        package let contract: StripeContracts.API
        package let product: String
    }
}

extension Stripe.Path.Climate {
    public func product(_ product: String) -> Stripe.Path.Climate.Product { .init(contract: contract, product: product) }
}

extension Stripe.Path.Climate.Product {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ClimateProduct {
        try await self.contract.climate.products.get(product: self.product, StripeContracts3.Climate.Products.Request.GetQuery(expand: expand))
    }
}
