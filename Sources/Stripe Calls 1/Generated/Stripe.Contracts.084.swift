public import Stripe_Contracts_4
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Forwarding {
    public struct Requests: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Forwarding {
    public var requests: Stripe.Path.Forwarding.Requests { .init(contract: contract) }
}

extension Stripe.Path.Forwarding.Requests {
    public func list(
        created: StripeContracts4.Forwarding.Requests.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts4.Forwarding.Requests.Reply.List {
        try await self.contract.forwarding.requests.list(
            StripeContracts4.Forwarding.Requests.Request.ListQuery(created: created, endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        paymentMethod: String,
        replacements: [StripeContracts4.Forwarding.Requests.Request.Create.Replacements],
        url: String,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        request: StripeContracts4.Forwarding.Requests.Request.Create.Request? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.ForwardingRequest {
        try await self.contract.forwarding.requests.create(
            StripeContracts4.Forwarding.Requests.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts4.Forwarding.Requests.Request.Create(paymentMethod: paymentMethod, replacements: replacements, url: url, expand: expand, metadata: metadata, request: request)
        )
    }
}
