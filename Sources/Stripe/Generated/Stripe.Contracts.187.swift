public import Stripe_Calls_1
public import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_6

extension Stripe.Path {
    public struct Source: Sendable {
        package let contract: StripeContracts.API
        package let source: String
    }
}

extension Stripe.Path {
    public func source(_ source: String) -> Stripe.Path.Source { .init(contract: contract, source: source) }
}

extension Stripe.Path.Source {
    public func get(clientSecret: String? = nil, expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Source {
        try await self.contract.sources.get(source: self.source, StripeContracts7.Sources.Request.GetQuery(clientSecret: clientSecret, expand: expand))
    }

    public func update(
        amount: Int64? = nil,
        expand: [String]? = nil,
        mandate: StripeContracts7.Sources.Request.Update.Mandate? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        owner: StripeContracts7.Sources.Request.Update.Owner? = nil,
        sourceOrder: StripeContracts7.Sources.Request.Update.SourceOrder? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Source {
        try await self.contract.sources.update(
            source: self.source,
            StripeContracts7.Sources.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Sources.Request.Update(amount: amount, expand: expand, mandate: mandate, metadata: metadata, owner: owner, sourceOrder: sourceOrder)
        )
    }

    public func verify(values: [String], expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Source {
        try await self.contract.sources.verify(
            source: self.source,
            StripeContracts7.Sources.Request.VerifyHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Sources.Request.Verify(values: values, expand: expand)
        )
    }
}
