public import Stripe_Calls_1
public import Stripe_Contracts_1
import Stripe_Contracts_11
public import Stripe_Types
public import Stripe_Types_4

extension Stripe.Path.V2.Core {
    public struct EventDestination: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.V2.Core {
    public func eventDestination(_ id: String) -> Stripe.Path.V2.Core.EventDestination { .init(contract: contract, id: id) }
}

extension Stripe.Path.V2.Core.EventDestination {
    public func get(include: [String]? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreEventDestination {
        try await self.contract.v2.core.eventDestinations.get(id: self.id, StripeContracts1.V2.Core.EventDestinations.Request.GetQuery(include: include))
    }

    public func update(
        description: String? = nil,
        enabledEvents: [String]? = nil,
        include: [String]? = nil,
        metadata: [String: String]? = nil,
        name: String? = nil,
        webhookEndpoint: StripeContracts1.V2.Core.EventDestinations.Request.Update.WebhookEndpoint? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.V2CoreEventDestination {
        try await self.contract.v2.core.eventDestinations.update(
            id: self.id,
            StripeContracts1.V2.Core.EventDestinations.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts1.V2.Core.EventDestinations.Request.Update(
                description: description,
                enabledEvents: enabledEvents,
                include: include,
                metadata: metadata,
                name: name,
                webhookEndpoint: webhookEndpoint
            )
        )
    }

    public func delete(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2DeletedObject {
        try await self.contract.v2.core.eventDestinations.delete(id: self.id, StripeContracts1.V2.Core.EventDestinations.Request.DeleteHeaders(idempotencyKey: idempotencyKey))
    }

    public func disable(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreEventDestination {
        try await self.contract.v2.core.eventDestinations.disable(id: self.id, StripeContracts1.V2.Core.EventDestinations.Request.DisableHeaders(idempotencyKey: idempotencyKey))
    }

    public func enable(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreEventDestination {
        try await self.contract.v2.core.eventDestinations.enable(id: self.id, StripeContracts1.V2.Core.EventDestinations.Request.EnableHeaders(idempotencyKey: idempotencyKey))
    }

    public func ping(idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.V2CoreEvent {
        try await self.contract.v2.core.eventDestinations.ping(id: self.id, StripeContracts1.V2.Core.EventDestinations.Request.PingHeaders(idempotencyKey: idempotencyKey))
    }
}
