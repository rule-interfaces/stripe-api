public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct Transaction: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Treasury {
    public func transaction(_ id: String) -> Stripe.Path.Treasury.Transaction { .init(contract: contract, id: id) }
}

extension Stripe.Path.Treasury.Transaction {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryTransaction {
        try await self.contract.treasury.transactions.get(id: self.id, StripeContracts9.Treasury.Transactions.Request.GetQuery(expand: expand))
    }
}
