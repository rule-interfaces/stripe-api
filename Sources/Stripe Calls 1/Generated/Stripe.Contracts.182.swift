public import Stripe_Contracts_8
public import Stripe_Types

extension Stripe.Path.Tax.Transaction {
    public struct LineItems: Sendable {
        package let contract: StripeContracts.API
        package let transaction: String
    }
}

extension Stripe.Path.Tax.Transaction {
    public var lineItems: Stripe.Path.Tax.Transaction.LineItems { .init(contract: contract, transaction: transaction) }
}

extension Stripe.Path.Tax.Transaction.LineItems {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Tax.Transactions.LineItems.Reply.List {
        try await self.contract.tax.transactions.lineItems.list(
            transaction: self.transaction,
            StripeContracts8.Tax.Transactions.LineItems.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
