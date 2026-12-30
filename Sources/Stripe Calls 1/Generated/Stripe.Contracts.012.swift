public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Apps {
    public struct Secrets: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Apps {
    public var secrets: Stripe.Path.Apps.Secrets { .init(contract: contract) }
}

extension Stripe.Path.Apps.Secrets {
    public func list(
        scope: StripeContracts2.Apps.Secrets.Request.ListQuery.Scope,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Apps.Secrets.Reply.List {
        try await self.contract.apps.secrets.list(StripeContracts2.Apps.Secrets.Request.ListQuery(scope: scope, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }

    public func create(
        name: String,
        payload: String,
        scope: StripeContracts2.Apps.Secrets.Request.Create.Scope,
        expand: [String]? = nil,
        expiresAt: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.AppsSecret {
        try await self.contract.apps.secrets.create(
            StripeContracts2.Apps.Secrets.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Apps.Secrets.Request.Create(name: name, payload: payload, scope: scope, expand: expand, expiresAt: expiresAt)
        )
    }
}
