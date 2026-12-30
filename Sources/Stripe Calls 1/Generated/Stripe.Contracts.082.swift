import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.FinancialConnections {
    public struct Transaction: Sendable {
        package let contract: StripeContracts.API
        package let transaction: String
    }
}

extension Stripe.Path.FinancialConnections {
    public func transaction(_ transaction: String) -> Stripe.Path.FinancialConnections.Transaction { .init(contract: contract, transaction: transaction) }
}

extension Stripe.Path.FinancialConnections.Transaction {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsTransaction {
        try await self.contract.financialConnections.transactions.get(transaction: self.transaction, StripeContracts4.FinancialConnections.Transactions.Request.GetQuery(expand: expand))
    }
}
