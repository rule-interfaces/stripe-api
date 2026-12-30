public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct TaxId: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
        package let id: String
    }
}

extension Stripe.Path.Customer {
    public func taxId(_ id: String) -> Stripe.Path.Customer.TaxId { .init(contract: contract, customer: customer, id: id) }
}

extension Stripe.Path.Customer.TaxId {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TaxId {
        try await self.contract.customers.taxIds.get(customer: self.customer, id: self.id, StripeContracts3.Customers.TaxIds.Request.GetQuery(expand: expand))
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedTaxId { try await self.contract.customers.taxIds.delete(customer: self.customer, id: self.id) }
}
