public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Radar {
    public struct ValueLists: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Radar {
    public var valueLists: Stripe.Path.Radar.ValueLists { .init(contract: contract) }
}

extension Stripe.Path.Radar.ValueLists {
    public func list(
        alias: String? = nil,
        contains: String? = nil,
        created: StripeContracts6.Radar.ValueLists.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Radar.ValueLists.Reply.List {
        try await self.contract.radar.valueLists.list(
            StripeContracts6.Radar.ValueLists.Request.ListQuery(
                alias: alias,
                contains: contains,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        alias: String,
        name: String,
        expand: [String]? = nil,
        itemType: StripeContracts6.Radar.ValueLists.Request.Create.ItemType? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.RadarValueList {
        try await self.contract.radar.valueLists.create(
            StripeContracts6.Radar.ValueLists.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Radar.ValueLists.Request.Create(alias: alias, name: name, expand: expand, itemType: itemType, metadata: metadata)
        )
    }
}
