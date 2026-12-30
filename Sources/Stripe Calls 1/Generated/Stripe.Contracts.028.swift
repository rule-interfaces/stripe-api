import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_1

extension Stripe.Path.Billing {
    public struct MeterEvents: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Billing {
    public var meterEvents: Stripe.Path.Billing.MeterEvents { .init(contract: contract) }
}

extension Stripe.Path.Billing.MeterEvents {
    public func create(
        eventName: String,
        payload: [String: String],
        expand: [String]? = nil,
        identifier: String? = nil,
        timestamp: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.BillingMeterEvent {
        try await self.contract.billing.meterEvents.create(
            StripeContracts2.Billing.MeterEvents.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.MeterEvents.Request.Create(eventName: eventName, payload: payload, expand: expand, identifier: identifier, timestamp: timestamp)
        )
    }
}
