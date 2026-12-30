public import Stripe_Contracts_4
public import Stripe_Types

extension Stripe.Path {
    public struct Events: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var events: Stripe.Path.Events { .init(contract: contract) }
}

extension Stripe.Path.Events {
    public func list(
        created: StripeContracts4.Events.Request.ListQuery.Created? = nil,
        deliverySuccess: Bool? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        type: String? = nil,
        types: [String]? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Events.Reply.List {
        try await self.contract.events.list(
            StripeContracts4.Events.Request.ListQuery(
                created: created,
                deliverySuccess: deliverySuccess,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                type: type,
                types: types
            )
        )
    }
}
