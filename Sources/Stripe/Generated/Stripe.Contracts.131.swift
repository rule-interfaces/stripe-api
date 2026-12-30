public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Customer {
    public struct CashBalance: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path.Customer {
    public var cashBalance: Stripe.Path.Customer.CashBalance { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.Customer.CashBalance {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.CashBalance {
        try await self.contract.customers.cashBalance.get(customer: self.customer, StripeContracts3.Customers.CashBalance.Request.GetQuery(expand: expand))
    }

    public func update(
        expand: [String]? = nil,
        settings: StripeContracts3.Customers.CashBalance.Request.Update.Settings? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.CashBalance {
        try await self.contract.customers.cashBalance.update(
            customer: self.customer,
            StripeContracts3.Customers.CashBalance.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.CashBalance.Request.Update(expand: expand, settings: settings)
        )
    }
}
