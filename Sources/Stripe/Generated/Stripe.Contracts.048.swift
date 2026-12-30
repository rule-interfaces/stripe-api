public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types

extension Stripe.Path.V2.Core {
    public struct Events: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Core {
    public var events: Stripe.Path.V2.Core.Events { .init(contract: contract) }
}

extension Stripe.Path.V2.Core.Events {
    public func list(
        created: StripeContracts1.V2.Core.Events.Request.ListQuery.Created? = nil,
        limit: Int64? = nil,
        objectId: String? = nil,
        page: String? = nil,
        types: [String]? = nil
    ) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.Events.Reply.List {
        try await self.contract.v2.core.events.list(StripeContracts1.V2.Core.Events.Request.ListQuery(created: created, limit: limit, objectId: objectId, page: page, types: types))
    }
}
