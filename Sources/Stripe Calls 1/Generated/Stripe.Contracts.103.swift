public import Stripe_Contracts_5
public import Stripe_Types

extension Stripe.Path.Issuing {
    public struct PhysicalBundles: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Issuing {
    public var physicalBundles: Stripe.Path.Issuing.PhysicalBundles { .init(contract: contract) }
}

extension Stripe.Path.Issuing.PhysicalBundles {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery.Status? = nil,
        type: StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery.TypeValue? = nil
    ) async throws(Stripe.Failure) -> StripeContracts5.Issuing.PhysicalBundles.Reply.List {
        try await self.contract.issuing.physicalBundles.list(
            StripeContracts5.Issuing.PhysicalBundles.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, status: status, type: type)
        )
    }
}
