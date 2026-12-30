import Stripe_Contracts_2
public import Stripe_Types

extension Stripe.Path.Billing {
    public struct Alert: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Billing {
    public func alert(_ id: String) -> Stripe.Path.Billing.Alert { .init(contract: contract, id: id) }
}

extension Stripe.Path.Billing.Alert {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.BillingAlert {
        try await self.contract.billing.alerts.get(id: self.id, StripeContracts2.Billing.Alerts.Request.GetQuery(expand: expand))
    }

    public func activate(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingAlert {
        try await self.contract.billing.alerts.activate(
            id: self.id,
            StripeContracts2.Billing.Alerts.Request.ActivateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.Alerts.Request.Activate(expand: expand)
        )
    }

    public func archive(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingAlert {
        try await self.contract.billing.alerts.archive(
            id: self.id,
            StripeContracts2.Billing.Alerts.Request.ArchiveHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.Alerts.Request.Archive(expand: expand)
        )
    }

    public func deactivate(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.BillingAlert {
        try await self.contract.billing.alerts.deactivate(
            id: self.id,
            StripeContracts2.Billing.Alerts.Request.DeactivateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.Alerts.Request.Deactivate(expand: expand)
        )
    }
}
