import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe.Path.Radar {
    public struct Item: Sendable {
        package let contract: StripeContracts.API
        package let item: String
    }
}

extension Stripe.Path.Radar {
    public func item(_ item: String) -> Stripe.Path.Radar.Item { .init(contract: contract, item: item) }
}

extension Stripe.Path.Radar.Item {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.RadarValueListItem {
        try await self.contract.radar.valueListItems.get(item: self.item, StripeContracts6.Radar.ValueListItems.Request.GetQuery(expand: expand))
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedRadarValueListItem { try await self.contract.radar.valueListItems.delete(item: self.item) }
}
