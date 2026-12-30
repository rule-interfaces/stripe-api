public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path.FinancialConnections {
    public struct Transactions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.FinancialConnections {
    public var transactions: Stripe.Path.FinancialConnections.Transactions { .init(contract: contract) }
}

extension Stripe.Path.FinancialConnections.Transactions {
    public func list(
        account: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        transactedAt: StripeContracts4.FinancialConnections.Transactions.Request.ListQuery.TransactedAt? = nil,
        transactionRefresh: StripeContracts4.FinancialConnections.Transactions.Request.ListQuery.TransactionRefresh? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.FinancialConnections.Transactions.Reply.List {
        try await self.contract.financialConnections.transactions.list(
            StripeContracts4.FinancialConnections.Transactions.Request.ListQuery(
                account: account,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                transactedAt: transactedAt,
                transactionRefresh: transactionRefresh
            )
        )
    }
}
