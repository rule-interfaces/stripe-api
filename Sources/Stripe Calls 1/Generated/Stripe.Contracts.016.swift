import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path {
    public struct Balance: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var balance: Stripe.Path.Balance { .init(contract: contract) }
}

extension Stripe.Path.Balance {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Balance { try await self.contract.balance.get(StripeContracts2.Balance.Request.GetQuery(expand: expand)) }
}
