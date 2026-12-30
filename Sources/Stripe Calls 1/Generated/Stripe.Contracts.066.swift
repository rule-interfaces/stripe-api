import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Entitlements {
    public struct ActiveEntitlement: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Entitlements {
    public func activeEntitlement(_ id: String) -> Stripe.Path.Entitlements.ActiveEntitlement { .init(contract: contract, id: id) }
}

extension Stripe.Path.Entitlements.ActiveEntitlement {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.EntitlementsActiveEntitlement {
        try await self.contract.entitlements.activeEntitlements.get(id: self.id, StripeContracts4.Entitlements.ActiveEntitlements.Request.GetQuery(expand: expand))
    }
}
