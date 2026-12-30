import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe.Path.Radar {
    public struct ValueList: Sendable {
        package let contract: StripeContracts.API
        package let valueList: String
    }
}

extension Stripe.Path.Radar {
    public func valueList(_ valueList: String) -> Stripe.Path.Radar.ValueList { .init(contract: contract, valueList: valueList) }
}

extension Stripe.Path.Radar.ValueList {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.RadarValueList {
        try await self.contract.radar.valueLists.get(valueList: self.valueList, StripeContracts6.Radar.ValueLists.Request.GetQuery(expand: expand))
    }

    public func update(
        alias: String? = nil,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        name: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.RadarValueList {
        try await self.contract.radar.valueLists.update(
            valueList: self.valueList,
            StripeContracts6.Radar.ValueLists.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Radar.ValueLists.Request.Update(alias: alias, expand: expand, metadata: metadata, name: name)
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedRadarValueList { try await self.contract.radar.valueLists.delete(valueList: self.valueList) }
}
