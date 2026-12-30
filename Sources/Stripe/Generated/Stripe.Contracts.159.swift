public import Stripe_Calls_1
import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path {
    public struct Session: Sendable {
        package let contract: StripeContracts.API
        package let session: String
    }
}

extension Stripe.Path {
    public func session(_ session: String) -> Stripe.Path.Session { .init(contract: contract, session: session) }
}

extension Stripe.Path.Session {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.FinancialConnectionsSession {
        try await self.contract.linkAccountSessions.get(session: self.session, StripeContracts5.LinkAccountSessions.Request.GetQuery(expand: expand))
    }
}
