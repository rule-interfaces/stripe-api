import Stripe_Contracts_2
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.Billing {
    public struct Meter: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Billing {
    public func meter(_ id: String) -> Stripe.Path.Billing.Meter { .init(contract: contract, id: id) }
}

extension Stripe.Path.Billing.Meter {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.BillingMeter {
        try await self.contract.billing.meters.get(id: self.id, StripeContracts2.Billing.Meters.Request.GetQuery(expand: expand))
    }

    public func update(displayName: String? = nil, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingMeter {
        try await self.contract.billing.meters.update(
            id: self.id,
            StripeContracts2.Billing.Meters.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.Meters.Request.Update(displayName: displayName, expand: expand)
        )
    }

    public func deactivate(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingMeter {
        try await self.contract.billing.meters.deactivate(
            id: self.id,
            StripeContracts2.Billing.Meters.Request.DeactivateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.Meters.Request.Deactivate(expand: expand)
        )
    }

    public func reactivate(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingMeter {
        try await self.contract.billing.meters.reactivate(
            id: self.id,
            StripeContracts2.Billing.Meters.Request.ReactivateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.Meters.Request.Reactivate(expand: expand)
        )
    }
}
