public import JSON
public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types

extension Stripe.Path.V2.Billing {
    public struct MeterEventStream: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Billing {
    public var meterEventStream: Stripe.Path.V2.Billing.MeterEventStream { .init(contract: contract) }
}

extension Stripe.Path.V2.Billing.MeterEventStream {
    public func create(events: [StripeContracts1.V2.Billing.MeterEventStream.Request.Create.Events], idempotencyKey: String? = nil) async throws(Stripe.Failure) -> JSON {
        try await self.contract.v2.billing.meterEventStream.create(
            StripeContracts1.V2.Billing.MeterEventStream.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Billing.MeterEventStream.Request.Create(events: events)
        )
    }
}
