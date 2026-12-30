import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Balance.History {
    public struct Item: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Balance.History {
    public func callAsFunction(_ id: String) -> Stripe.Path.Balance.History.Item { .init(contract: contract, id: id) }
}

extension Stripe.Path.Balance.History.Item {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.BalanceTransaction {
        try await self.contract.balance.history.get(id: self.id, StripeContracts2.Balance.History.Request.GetQuery(expand: expand))
    }
}
