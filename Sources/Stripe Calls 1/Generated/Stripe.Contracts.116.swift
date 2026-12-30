public import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path {
    public struct LinkAccountSessions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var linkAccountSessions: Stripe.Path.LinkAccountSessions { .init(contract: contract) }
}

extension Stripe.Path.LinkAccountSessions {
    public func create(
        accountHolder: StripeContracts5.LinkAccountSessions.Request.Create.AccountHolder,
        permissions: [StripeContracts5.LinkAccountSessions.Request.Create.Permissions],
        expand: [String]? = nil,
        filters: StripeContracts5.LinkAccountSessions.Request.Create.Filters? = nil,
        limits: StripeContracts5.LinkAccountSessions.Request.Create.Limits? = nil,
        manualEntry: StripeContracts5.LinkAccountSessions.Request.Create.ManualEntry? = nil,
        prefetch: [StripeContracts5.LinkAccountSessions.Request.Create.Prefetch]? = nil,
        returnUrl: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsSession {
        try await self.contract.linkAccountSessions.create(
            StripeContracts5.LinkAccountSessions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts5.LinkAccountSessions.Request.Create(
                accountHolder: accountHolder,
                permissions: permissions,
                expand: expand,
                filters: filters,
                limits: limits,
                manualEntry: manualEntry,
                prefetch: prefetch,
                returnUrl: returnUrl
            )
        )
    }
}
