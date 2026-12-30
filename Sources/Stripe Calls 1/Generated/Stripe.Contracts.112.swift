import Stripe_Contracts_5
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Issuing {
    public struct PhysicalBundle: Sendable {
        package let contract: StripeContracts.API
        package let physicalBundle: String
    }
}

extension Stripe.Path.Issuing {
    public func physicalBundle(_ physicalBundle: String) -> Stripe.Path.Issuing.PhysicalBundle { .init(contract: contract, physicalBundle: physicalBundle) }
}

extension Stripe.Path.Issuing.PhysicalBundle {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.IssuingPhysicalBundle {
        try await self.contract.issuing.physicalBundles.get(physicalBundle: self.physicalBundle, StripeContracts5.Issuing.PhysicalBundles.Request.GetQuery(expand: expand))
    }
}
