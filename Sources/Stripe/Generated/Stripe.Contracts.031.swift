public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct TransactionEntry: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Treasury {
    public func transactionEntry(_ id: String) -> Stripe.Path.Treasury.TransactionEntry { .init(contract: contract, id: id) }
}

extension Stripe.Path.Treasury.TransactionEntry {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryTransactionEntry {
        try await self.contract.treasury.transactionEntries.get(id: self.id, StripeContracts9.Treasury.TransactionEntries.Request.GetQuery(expand: expand))
    }
}
