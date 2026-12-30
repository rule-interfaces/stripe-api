public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct Discount: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path.Customer {
    public var discount: Stripe.Path.Customer.Discount { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.Customer.Discount {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Discount {
        try await self.contract.customers.discount.get(customer: self.customer, StripeContracts3.Customers.Discount.Request.GetQuery(expand: expand))
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedDiscount { try await self.contract.customers.discount.delete(customer: self.customer) }
}
