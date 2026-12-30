public import Stripe_Calls_1
import Stripe_Contracts_3
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Customer {
    public struct CashBalanceTransaction: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
        package let transaction: String
    }
}

extension Stripe.Path.Customer {
    public func cashBalanceTransaction(_ transaction: String) -> Stripe.Path.Customer.CashBalanceTransaction { .init(contract: contract, customer: customer, transaction: transaction) }
}

extension Stripe.Path.Customer.CashBalanceTransaction {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.CustomerCashBalanceTransaction {
        try await self.contract.customers.cashBalanceTransactions.get(
            customer: self.customer,
            transaction: self.transaction,
            StripeContracts3.Customers.CashBalanceTransactions.Request.GetQuery(expand: expand)
        )
    }
}
