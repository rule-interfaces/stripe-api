public import Stripe_Calls_1
public import Stripe_Contracts_3
public import Stripe_Types

extension Stripe.Path.Customer {
    public struct CashBalanceTransactions: Sendable {
        package let contract: StripeContracts.API
        package let customer: String
    }
}

extension Stripe.Path.Customer {
    public var cashBalanceTransactions: Stripe.Path.Customer.CashBalanceTransactions { .init(contract: contract, customer: customer) }
}

extension Stripe.Path.Customer.CashBalanceTransactions {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts3.Customers.CashBalanceTransactions.Reply.List {
        try await self.contract.customers.cashBalanceTransactions.list(
            customer: self.customer,
            StripeContracts3.Customers.CashBalanceTransactions.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
