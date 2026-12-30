public import Stripe_Calls_1
import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct BalanceTransaction: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path {
    public func balanceTransaction(_ id: String) -> Stripe.Path.BalanceTransaction { .init(contract: contract, id: id) }
}

extension Stripe.Path.BalanceTransaction {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.BalanceTransaction {
        try await self.contract.balanceTransactions.get(id: self.id, StripeContracts2.BalanceTransactions.Request.GetQuery(expand: expand))
    }
}
