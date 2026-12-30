public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct OutboundPayment: Sendable {
        package let contract: StripeContracts.API
        package let id: String
    }
}

extension Stripe.Path.Treasury {
    public func outboundPayment(_ id: String) -> Stripe.Path.Treasury.OutboundPayment { .init(contract: contract, id: id) }
}

extension Stripe.Path.Treasury.OutboundPayment {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundPayment {
        try await self.contract.treasury.outboundPayments.get(id: self.id, StripeContracts9.Treasury.OutboundPayments.Request.GetQuery(expand: expand))
    }

    public func cancel(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundPayment {
        try await self.contract.treasury.outboundPayments.cancel(
            id: self.id,
            StripeContracts9.Treasury.OutboundPayments.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.OutboundPayments.Request.Cancel(expand: expand)
        )
    }
}
