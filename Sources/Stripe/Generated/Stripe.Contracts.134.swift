public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Customer {
    public struct PaymentMethods: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path.Customer {
    public var paymentMethods: Stripe.Path.Customer.PaymentMethods { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.Customer.PaymentMethods {
    public func list(
        allowRedisplay: StripeContracts3.Customers.PaymentMethods.Request.ListQuery.AllowRedisplay? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        type: StripeContracts3.Customers.PaymentMethods.Request.ListQuery.TypeValue? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Customers.PaymentMethods.Reply.List {
        try await self.contract.customers.paymentMethods.list(
            customer: self.customer,
            StripeContracts3.Customers.PaymentMethods.Request.ListQuery(
                allowRedisplay: allowRedisplay,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                type: type
            )
        )
    }
}
