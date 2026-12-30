import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Tax {
    public struct Transaction: Sendable {
        package let contract: StripeContracts.API
        package let transaction: String
    }
}

extension Stripe.Path.Tax {
    public func transaction(_ transaction: String) -> Stripe.Path.Tax.Transaction { .init(contract: contract, transaction: transaction) }
}

extension Stripe.Path.Tax.Transaction {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TaxTransaction {
        try await self.contract.tax.transactions.get(transaction: self.transaction, StripeContracts8.Tax.Transactions.Request.GetQuery(expand: expand))
    }
}
