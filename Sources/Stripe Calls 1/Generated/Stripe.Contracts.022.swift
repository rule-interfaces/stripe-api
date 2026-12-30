public import Stripe_Contracts_2
public import Stripe_Types

extension Stripe.Path.Billing {
    public struct Alerts: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Billing {
    public var alerts: Stripe.Path.Billing.Alerts { .init(contract: contract) }
}

extension Stripe.Path.Billing.Alerts {
    public func list(
        alertType: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        meter: String? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts2.Billing.Alerts.Reply.List {
        try await self.contract.billing.alerts.list(
            StripeContracts2.Billing.Alerts.Request.ListQuery(alertType: alertType, endingBefore: endingBefore, expand: expand, limit: limit, meter: meter, startingAfter: startingAfter)
        )
    }

    public func create(
        title: String,
        expand: [String]? = nil,
        usageThreshold: StripeContracts2.Billing.Alerts.Request.Create.UsageThreshold? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.BillingAlert {
        try await self.contract.billing.alerts.create(
            StripeContracts2.Billing.Alerts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts2.Billing.Alerts.Request.Create(title: title, expand: expand, usageThreshold: usageThreshold)
        )
    }
}
