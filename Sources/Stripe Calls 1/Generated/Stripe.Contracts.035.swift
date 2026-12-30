public import Stripe_Contracts_2
public import Stripe_Types

extension Stripe.Path.Billing.Meter {
    public struct EventSummaries: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Billing.Meter {
    public var eventSummaries: Stripe.Path.Billing.Meter.EventSummaries { .init(contract: contract, id: id) }
}

extension Stripe.Path.Billing.Meter.EventSummaries {
    public func list(
        customer: String,
        endTime: Int64,
        startTime: Int64,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        valueGroupingWindow: StripeContracts2.Billing.Meters.EventSummaries.Request.ListQuery.ValueGroupingWindow? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Billing.Meters.EventSummaries.Reply.List {
        try await self.contract.billing.meters.eventSummaries.list(
            id: self.id,
            StripeContracts2.Billing.Meters.EventSummaries.Request.ListQuery(
                customer: customer,
                endTime: endTime,
                startTime: startTime,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                valueGroupingWindow: valueGroupingWindow
            )
        )
    }
}
