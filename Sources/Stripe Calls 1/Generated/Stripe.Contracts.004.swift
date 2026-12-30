public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path {
    public struct AccountSessions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var accountSessions: Stripe.Path.AccountSessions { .init(contract: contract) }
}

extension Stripe.Path.AccountSessions {
    public func create(
        account: String,
        components: StripeContracts2.AccountSessions.Request.Create.Components,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.AccountSession {
        try await self.contract.accountSessions.create(
            StripeContracts2.AccountSessions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.AccountSessions.Request.Create(account: account, components: components, expand: expand)
        )
    }
}
