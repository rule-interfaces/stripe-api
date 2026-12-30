import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Climate {
    public struct Supplier: Sendable {
        package let contract: StripeContracts.API
        package let supplier: String
    }
}

extension Stripe.Path.Climate {
    public func supplier(_ supplier: String) -> Stripe.Path.Climate.Supplier { .init(contract: contract, supplier: supplier) }
}

extension Stripe.Path.Climate.Supplier {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ClimateSupplier {
        try await self.contract.climate.suppliers.get(supplier: self.supplier, StripeContracts3.Climate.Suppliers.Request.GetQuery(expand: expand))
    }
}
