public import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Billing {
    public struct MeterEventAdjustments: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Billing {
    public var meterEventAdjustments: Stripe.Path.Billing.MeterEventAdjustments { .init(contract: contract) }
}

extension Stripe.Path.Billing.MeterEventAdjustments {
    public func create(
        eventName: String,
        cancel: StripeContracts2.Billing.MeterEventAdjustments.Request.Create.Cancel? = nil,
        expand: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.BillingMeterEventAdjustment {
        try await self.contract.billing.meterEventAdjustments.create(
            StripeContracts2.Billing.MeterEventAdjustments.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.MeterEventAdjustments.Request.Create(eventName: eventName, cancel: cancel, expand: expand)
        )
    }
}
