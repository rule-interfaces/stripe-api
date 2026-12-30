public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Apps.Secrets {
    public struct Delete: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Apps.Secrets {
    public var delete: Stripe.Path.Apps.Secrets.Delete { .init(contract: contract) }
}

extension Stripe.Path.Apps.Secrets.Delete {
    public func create(
        name: String,
        scope: StripeContracts2.Apps.Secrets.Delete.Request.Create.Scope,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.AppsSecret {
        try await self.contract.apps.secrets.delete.create(
            StripeContracts2.Apps.Secrets.Delete.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Apps.Secrets.Delete.Request.Create(name: name, scope: scope, expand: expand)
        )
    }
}
