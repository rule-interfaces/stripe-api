public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Customer {
    public struct BalanceTransaction: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
        package let transaction: String
    }
}

extension Stripe.Path.Customer {
    public func balanceTransaction(_ transaction: String) -> Stripe.Path.Customer.BalanceTransaction { .init(contract: contract, customer: customer, transaction: transaction) }
}

extension Stripe.Path.Customer.BalanceTransaction {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.CustomerBalanceTransaction {
        try await self.contract.customers.balanceTransactions.get(
            customer: self.customer,
            transaction: self.transaction,
            StripeContracts3.Customers.BalanceTransactions.Request.GetQuery(expand: expand)
        )
    }

    public func update(
        description: String? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.CustomerBalanceTransaction {
        try await self.contract.customers.balanceTransactions.update(
            customer: self.customer,
            transaction: self.transaction,
            StripeContracts3.Customers.BalanceTransactions.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts3.Customers.BalanceTransactions.Request.Update(description: description, expand: expand, metadata: metadata)
        )
    }
}
