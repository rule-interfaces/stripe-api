public import Stripe_Calls_1
public import Stripe_Contracts_2
public import Stripe_Types

extension Stripe.Path.AccountStep {
    public struct Capabilities: Sendable {
        package let contract: StripeContracts.API
        package let account: String
    }
}

extension Stripe.Path.AccountStep {
    public var capabilities: Stripe.Path.AccountStep.Capabilities { .init(contract: contract, account: account) }
}

extension Stripe.Path.AccountStep.Capabilities {
    public func list(expand: [String]? = nil) async throws(Stripe.Failure) -> StripeContracts2.Accounts.Capabilities.Reply.List {
        try await self.contract.accounts.capabilities.list(account: self.account, StripeContracts2.Accounts.Capabilities.Request.ListQuery(expand: expand))
    }
}
