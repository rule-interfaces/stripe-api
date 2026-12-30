public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Topup: Sendable {
        package let contract: StripeContracts.API
        package let topup: String
    }
}

extension Stripe.Path {
    public func topup(_ topup: String) -> Stripe.Path.Topup { .init(contract: contract, topup: topup) }
}

extension Stripe.Path.Topup {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Topup {
        try await self.contract.topups.get(topup: self.topup, StripeContracts9.Topups.Request.GetQuery(expand: expand))
    }

    public func update(
        description: String? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Topup {
        try await self.contract.topups.update(
            topup: self.topup,
            StripeContracts9.Topups.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Topups.Request.Update(description: description, expand: expand, metadata: metadata)
        )
    }

    public func cancel(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Topup {
        try await self.contract.topups.cancel(topup: self.topup, StripeContracts9.Topups.Request.CancelHeaders(idempotencyKey: idempotencyKey), StripeContracts9.Topups.Request.Cancel(expand: expand))
    }
}
