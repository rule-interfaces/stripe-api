public import Stripe_Calls_1
import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.AccountStep {
    public struct Capability: Sendable {
        package let contract: StripeContracts.API
        package let account: String
        package let capability: String
    }
}

extension Stripe.Path.AccountStep {
    public func capability(_ capability: String) -> Stripe.Path.AccountStep.Capability { .init(contract: contract, account: account, capability: capability) }
}

extension Stripe.Path.AccountStep.Capability {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Capability {
        try await self.contract.accounts.capabilities.get(account: self.account, capability: self.capability, StripeContracts2.Accounts.Capabilities.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, requested: Bool? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Capability {
        try await self.contract.accounts.capabilities.update(
            account: self.account,
            capability: self.capability,
            StripeContracts2.Accounts.Capabilities.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Accounts.Capabilities.Request.Update(expand: expand, requested: requested)
        )
    }
}
