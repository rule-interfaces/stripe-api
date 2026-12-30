public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core {
    public struct EventDestinations: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.V2.Core {
    public var eventDestinations: Stripe.Path.V2.Core.EventDestinations { .init(contract: contract) }
}

extension Stripe.Path.V2.Core.EventDestinations {
    public func list(include: [String]? = nil, limit: Int64? = nil, page: String? = nil) async throws(Stripe.Failure) -> StripeContracts1.V2.Core.EventDestinations.Reply.List {
        try await self.contract.v2.core.eventDestinations.list(StripeContracts1.V2.Core.EventDestinations.Request.ListQuery(include: include, limit: limit, page: page))
    }

    public func create(
        enabledEvents: [String],
        eventPayload: StripeContracts1.V2.Core.EventDestinations.Request.Create.EventPayload,
        name: String,
        type: StripeContracts1.V2.Core.EventDestinations.Request.Create.TypeValue,
        amazonEventbridge: StripeContracts1.V2.Core.EventDestinations.Request.Create.AmazonEventbridge? = nil,
        azureEventGrid: StripeContracts1.V2.Core.EventDestinations.Request.Create.AzureEventGrid? = nil,
        description: String? = nil,
        eventsFrom: [String]? = nil,
        include: [StripeContracts1.V2.Core.EventDestinations.Request.Create.Include]? = nil,
        metadata: [String: String]? = nil,
        snapshotApiVersion: String? = nil,
        status: StripeContracts1.V2.Core.EventDestinations.Request.Create.Status? = nil,
        webhookEndpoint: StripeContracts1.V2.Core.EventDestinations.Request.Create.WebhookEndpoint? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreEventDestination {
        try await self.contract.v2.core.eventDestinations.create(
            StripeContracts1.V2.Core.EventDestinations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.EventDestinations.Request.Create(
                enabledEvents: enabledEvents,
                eventPayload: eventPayload,
                name: name,
                type: type,
                amazonEventbridge: amazonEventbridge,
                azureEventGrid: azureEventGrid,
                description: description,
                eventsFrom: eventsFrom,
                include: include,
                metadata: metadata,
                snapshotApiVersion: snapshotApiVersion,
                status: status,
                webhookEndpoint: webhookEndpoint
            )
        )
    }
}
