public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path.Entitlements {
    public struct ActiveEntitlements: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Entitlements {
    public var activeEntitlements: Stripe.Path.Entitlements.ActiveEntitlements { .init(contract: contract) }
}

extension Stripe.Path.Entitlements.ActiveEntitlements {
    public func list(
        customer: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Entitlements.ActiveEntitlements.Reply.List {
        try await self.contract.entitlements.activeEntitlements.list(
            StripeContracts4.Entitlements.ActiveEntitlements.Request.ListQuery(customer: customer, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
