public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_2

extension Stripe.Path.V2.Billing {
    public struct MeterEventAdjustments: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Billing {
    public var meterEventAdjustments: Stripe.Path.V2.Billing.MeterEventAdjustments { .init(contract: contract) }
}

extension Stripe.Path.V2.Billing.MeterEventAdjustments {
    public func create(
        cancel: StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create.Cancel,
        eventName: String,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2BillingMeterEventAdjustment {
        try await self.contract.v2.billing.meterEventAdjustments.create(
            StripeContracts1.V2.Billing.MeterEventAdjustments.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Billing.MeterEventAdjustments.Request.Create(cancel: cancel, eventName: eventName)
        )
    }
}
