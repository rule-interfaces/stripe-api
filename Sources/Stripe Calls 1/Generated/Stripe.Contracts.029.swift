public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Billing {
    public struct Meters: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Billing {
    public var meters: Stripe.Path.Billing.Meters { .init(contract: contract) }
}

extension Stripe.Path.Billing.Meters {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts2.Billing.Meters.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Billing.Meters.Reply.List {
        try await self.contract.billing.meters.list(
            StripeContracts2.Billing.Meters.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter, status: status)
        )
    }

    public func create(
        defaultAggregation: StripeContracts2.Billing.Meters.Request.Create.DefaultAggregation,
        displayName: String,
        eventName: String,
        customerMapping: StripeContracts2.Billing.Meters.Request.Create.CustomerMapping? = nil,
        eventTimeWindow: StripeContracts2.Billing.Meters.Request.Create.EventTimeWindow? = nil,
        expand: [String]? = nil,
        valueSettings: StripeContracts2.Billing.Meters.Request.Create.ValueSettings? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.BillingMeter {
        try await self.contract.billing.meters.create(
            StripeContracts2.Billing.Meters.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.Meters.Request.Create(
                defaultAggregation: defaultAggregation,
                displayName: displayName,
                eventName: eventName,
                customerMapping: customerMapping,
                eventTimeWindow: eventTimeWindow,
                expand: expand,
                valueSettings: valueSettings
            )
        )
    }
}
