public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct PaymentMethod: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
        package let paymentMethod: String
    }
}

extension Stripe.Path.Customer {
    public func paymentMethod(_ paymentMethod: String) -> Stripe.Path.Customer.PaymentMethod { .init(contract: contract, customer: customer, paymentMethod: paymentMethod) }
}

extension Stripe.Path.Customer.PaymentMethod {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.PaymentMethod {
        try await self.contract.customers.paymentMethods.get(customer: self.customer, paymentMethod: self.paymentMethod, StripeContracts3.Customers.PaymentMethods.Request.GetQuery(expand: expand))
    }
}
