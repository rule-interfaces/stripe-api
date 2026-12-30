public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer.Subscription {
    public struct Discount: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
        package let subscription: String
    }
}

extension Stripe.Path.Customer.Subscription {
    public var discount: Stripe.Path.Customer.Subscription.Discount { .init(contract: contract, customer: customer, subscription: subscription) }
}

extension Stripe.Path.Customer.Subscription.Discount {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Discount {
        try await self.contract.customers.subscriptions.discount.get(
            customer: self.customer,
            subscription: self.subscription,
            StripeContracts3.Customers.Subscriptions.Discount.Request.GetQuery(expand: expand)
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedDiscount {
        try await self.contract.customers.subscriptions.discount.delete(customer: self.customer, subscription: self.subscription)
    }
}
