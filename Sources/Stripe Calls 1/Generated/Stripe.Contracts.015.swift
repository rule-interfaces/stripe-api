import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Apps {
    public struct Install: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Apps {
    public func install(_ id: String) -> Stripe.Path.Apps.Install { .init(contract: contract, id: id) }
}

extension Stripe.Path.Apps.Install {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.AppsInstall {
        try await self.contract.apps.installs.get(id: self.id, StripeContracts2.Apps.Installs.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.AppsInstall {
        try await self.contract.apps.installs.update(
            id: self.id,
            StripeContracts2.Apps.Installs.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Apps.Installs.Request.Update(expand: expand)
        )
    }

    public func uninstall(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.AppsInstall {
        try await self.contract.apps.installs.uninstall(
            id: self.id,
            StripeContracts2.Apps.Installs.Request.UninstallHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Apps.Installs.Request.Uninstall(expand: expand)
        )
    }
}
