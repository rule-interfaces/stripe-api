public import Stripe_Calls_1
import Stripe_Contracts_6
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Payout: Sendable {
        package let contract: StripeContracts.API
        package let payout: String
    }
}

extension Stripe.Path {
    public func payout(_ payout: String) -> Stripe.Path.Payout { .init(contract: contract, payout: payout) }
}

extension Stripe.Path.Payout {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Payout {
        try await self.contract.payouts.get(payout: self.payout, StripeContracts6.Payouts.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Payout {
        try await self.contract.payouts.update(
            payout: self.payout,
            StripeContracts6.Payouts.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Payouts.Request.Update(expand: expand, metadata: metadata)
        )
    }

    public func cancel(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Payout {
        try await self.contract.payouts.cancel(
            payout: self.payout,
            StripeContracts6.Payouts.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Payouts.Request.Cancel(expand: expand)
        )
    }

    public func reverse(expand: [String]? = nil, metadata: [String: String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.Payout {
        try await self.contract.payouts.reverse(
            payout: self.payout,
            StripeContracts6.Payouts.Request.ReverseHeaders(idempotencyKey: idempotencyKey),
            StripeContracts6.Payouts.Request.Reverse(expand: expand, metadata: metadata)
        )
    }
}
