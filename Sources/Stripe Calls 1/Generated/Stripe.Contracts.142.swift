public import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_2

extension Stripe.Path.Radar {
    public struct ValueListItems: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Radar {
    public var valueListItems: Stripe.Path.Radar.ValueListItems { .init(contract: contract) }
}

extension Stripe.Path.Radar.ValueListItems {
    public func list(
        valueList: String,
        created: StripeContracts6.Radar.ValueListItems.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        value: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts6.Radar.ValueListItems.Reply.List {
        try await self.contract.radar.valueListItems.list(
            StripeContracts6.Radar.ValueListItems.Request.ListQuery(
                valueList: valueList,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                value: value
            )
        )
    }

    public func create(value: String, valueList: String, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.RadarValueListItem {
        try await self.contract.radar.valueListItems.create(
            StripeContracts6.Radar.ValueListItems.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Radar.ValueListItems.Request.Create(value: value, valueList: valueList, expand: expand)
        )
    }
}
