import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_2

extension Stripe.Path.Sigma {
    public struct SavedQuery: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Sigma {
    public func savedQuery(_ id: String) -> Stripe.Path.Sigma.SavedQuery { .init(contract: contract, id: id) }
}

extension Stripe.Path.Sigma.SavedQuery {
    public func update(expand: [String]? = nil, name: String? = nil, sql: String? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.SigmaSigmaApiQuery {
        try await self.contract.sigma.savedQueries.update(
            id: self.id,
            StripeContracts7.Sigma.SavedQueries.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Sigma.SavedQueries.Request.Update(expand: expand, name: name, sql: sql)
        )
    }
}
