public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core.Account {
    public struct PersonToken: Sendable {
        package let contract: StripeContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Stripe.Path.V2.Core.Account {
    public func personToken(_ id: String) -> Stripe.Path.V2.Core.Account.PersonToken { .init(contract: contract, accountId: accountId, id: id) }
}

extension Stripe.Path.V2.Core.Account.PersonToken {
    public func get() async throws(Stripe.Failure) -> Stripe.V2CoreAccountPersonToken { try await self.contract.v2.core.accounts.personTokens.get(accountId: self.accountId, id: self.id) }
}
