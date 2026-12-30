public import Stripe_Calls_1
import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_2

extension Stripe.Path.V2.Billing {
    public struct MeterEventSession: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Billing {
    public var meterEventSession: Stripe.Path.V2.Billing.MeterEventSession { .init(contract: contract) }
}

extension Stripe.Path.V2.Billing.MeterEventSession {
    public func create(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2BillingMeterEventSession {
        try await self.contract.v2.billing.meterEventSession.create(StripeContracts1.V2.Billing.MeterEventSession.Request.CreateHeaders(idempotencyKey: idempotencyKey))
    }
}
