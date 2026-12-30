public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_2

extension Stripe.Path.V2.Commerce.ProductCatalog {
    public struct Import: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.Commerce.ProductCatalog {
    public func `import`(_ id: String) -> Stripe.Path.V2.Commerce.ProductCatalog.Import { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.Commerce.ProductCatalog.Import {
    public func get() async throws(Stripe.Failure) -> Stripe.V2CommerceProductCatalogImport { try await self.contract.v2.commerce.productCatalog.imports.get(id: self.id) }
}
