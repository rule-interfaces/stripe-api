public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path.FinancialConnections {
    public struct Sessions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.FinancialConnections {
    public var sessions: Stripe.Path.FinancialConnections.Sessions { .init(contract: contract) }
}

extension Stripe.Path.FinancialConnections.Sessions {
    public func create(
        accountHolder: StripeContracts4.FinancialConnections.Sessions.Request.Create.AccountHolder,
        permissions: [StripeContracts4.FinancialConnections.Sessions.Request.Create.Permissions],
        expand: [String]? = nil,
        filters: StripeContracts4.FinancialConnections.Sessions.Request.Create.Filters? = nil,
        limits: StripeContracts4.FinancialConnections.Sessions.Request.Create.Limits? = nil,
        manualEntry: StripeContracts4.FinancialConnections.Sessions.Request.Create.ManualEntry? = nil,
        prefetch: [StripeContracts4.FinancialConnections.Sessions.Request.Create.Prefetch]? = nil,
        returnUrl: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsSession {
        try await self.contract.financialConnections.sessions.create(
            StripeContracts4.FinancialConnections.Sessions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.FinancialConnections.Sessions.Request.Create(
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
