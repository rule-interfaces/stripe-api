public import Coder
public import IETF_RFC_3339
public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_2

extension Stripe.Path.V2.Billing {
    public struct MeterEvents: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Billing {
    public var meterEvents: Stripe.Path.V2.Billing.MeterEvents { .init(contract: contract) }
}

extension Stripe.Path.V2.Billing.MeterEvents {
    public func create(
        eventName: String,
        payload: [String: String],
        identifier: String? = nil,
        timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2BillingMeterEvent {
        try await self.contract.v2.billing.meterEvents.create(
            StripeContracts1.V2.Billing.MeterEvents.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Billing.MeterEvents.Request.Create(eventName: eventName, payload: payload, identifier: identifier, timestamp: timestamp)
        )
    }
}
