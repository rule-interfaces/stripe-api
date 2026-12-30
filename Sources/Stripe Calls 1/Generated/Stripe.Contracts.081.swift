import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path.FinancialConnections {
    public struct Session: Sendable {
        package let contract: StripeContracts.API
        package let session: String
    }
}

extension Stripe.Path.FinancialConnections {
    public func session(_ session: String) -> Stripe.Path.FinancialConnections.Session { .init(contract: contract, session: session) }
}

extension Stripe.Path.FinancialConnections.Session {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsSession {
        try await self.contract.financialConnections.sessions.get(session: self.session, StripeContracts4.FinancialConnections.Sessions.Request.GetQuery(expand: expand))
    }
}
