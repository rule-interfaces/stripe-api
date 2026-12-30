public import Stripe_Calls_1
import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Refund: Sendable {
        package let contract: StripeContracts.API
        package let refund: String
    }
}

extension Stripe.Path {
    public func refund(_ refund: String) -> Stripe.Path.Refund { .init(contract: contract, refund: refund) }
}

extension Stripe.Path.Refund {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Refund {
        try await self.contract.refunds.get(refund: self.refund, StripeContracts7.Refunds.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Refund {
        try await self.contract.refunds.update(
            refund: self.refund,
            StripeContracts7.Refunds.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Refunds.Request.Update(expand: expand, metadata: metadata)
        )
    }

    public func cancel(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Refund {
        try await self.contract.refunds.cancel(
            refund: self.refund,
            StripeContracts7.Refunds.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts7.Refunds.Request.Cancel(expand: expand)
        )
    }
}
