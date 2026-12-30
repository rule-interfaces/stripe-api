public import Stripe_Calls_1
public import Stripe_Contracts_10
public import Stripe_Types
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe.Path {
    public struct WebhookEndpoint: Sendable {
        package let contract: StripeContracts.API
        package let webhookEndpoint: String
    }
}

extension Stripe.Path {
    public func webhookEndpoint(_ webhookEndpoint: String) -> Stripe.Path.WebhookEndpoint { .init(contract: contract, webhookEndpoint: webhookEndpoint) }
}

extension Stripe.Path.WebhookEndpoint {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.WebhookEndpoint {
        try await self.contract.webhookEndpoints.get(webhookEndpoint: self.webhookEndpoint, StripeContracts10.WebhookEndpoints.Request.GetQuery(expand: expand))
    }

    public func update(
        description: Stripe.Change<String>? = nil,
        disabled: Bool? = nil,
        enabledEvents: [StripeContracts10.WebhookEndpoints.Request.Update.EnabledEvents]? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        url: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.WebhookEndpoint {
        try await self.contract.webhookEndpoints.update(
            webhookEndpoint: self.webhookEndpoint,
            StripeContracts10.WebhookEndpoints.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts10.WebhookEndpoints.Request.Update(description: description, disabled: disabled, enabledEvents: enabledEvents, expand: expand, metadata: metadata, url: url)
        )
    }

    public func delete() async throws(Stripe.Failure) -> Stripe.DeletedWebhookEndpoint { try await self.contract.webhookEndpoints.delete(webhookEndpoint: self.webhookEndpoint) }
}
