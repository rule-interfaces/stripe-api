public import Stripe_Calls_1
import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe.Path {
    public struct TaxId: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path {
    public func taxId(_ id: String) -> Stripe.Path.TaxId { .init(contract: contract, id: id) }
}

extension Stripe.Path.TaxId {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TaxId { try await self.contract.taxIds.get(id: self.id, StripeContracts8.TaxIds.Request.GetQuery(expand: expand)) }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedTaxId { try await self.contract.taxIds.delete(id: self.id) }
}
