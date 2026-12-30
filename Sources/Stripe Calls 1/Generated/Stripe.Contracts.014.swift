public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Apps.Secrets {
    public struct Find: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Apps.Secrets {
    public var find: Stripe.Path.Apps.Secrets.Find { .init(contract: contract) }
}

extension Stripe.Path.Apps.Secrets.Find {
    public func get(name: String, scope: StripeContracts2.Apps.Secrets.Find.Request.GetQuery.Scope, expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.AppsSecret {
        try await self.contract.apps.secrets.find.get(StripeContracts2.Apps.Secrets.Find.Request.GetQuery(name: name, scope: scope, expand: expand))
    }
}
