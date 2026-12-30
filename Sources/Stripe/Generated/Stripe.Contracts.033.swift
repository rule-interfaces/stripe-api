public import Stripe_Calls_1
public import Stripe_Contracts_10
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path {
    public struct WebhookEndpoints: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path {
    public var webhookEndpoints: Stripe.Path.WebhookEndpoints { .init(contract: contract) }
}

extension Stripe.Path.WebhookEndpoints {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts10.WebhookEndpoints.Reply.List {
        try await self.contract.webhookEndpoints.list(StripeContracts10.WebhookEndpoints.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter))
    }

    public func create(
        enabledEvents: [StripeContracts10.WebhookEndpoints.Request.Create.EnabledEvents],
        url: String,
        apiVersion: StripeContracts10.WebhookEndpoints.Request.Create.ApiVersion? = nil,
        connect: Bool? = nil,
        description: Stripe.Change<String>? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.WebhookEndpoint {
        try await self.contract.webhookEndpoints.create(
            StripeContracts10.WebhookEndpoints.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts10.WebhookEndpoints.Request.Create(
                enabledEvents: enabledEvents,
                url: url,
                apiVersion: apiVersion,
                connect: connect,
                description: description,
                expand: expand,
                metadata: metadata
            )
        )
    }
}
