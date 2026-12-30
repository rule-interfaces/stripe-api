public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct OutboundTransfer: Sendable {
        package let contract: StripeContracts.API
        package let outboundTransfer: String
    }
}

extension Stripe.Path.Treasury {
    public func outboundTransfer(_ outboundTransfer: String) -> Stripe.Path.Treasury.OutboundTransfer { .init(contract: contract, outboundTransfer: outboundTransfer) }
}

extension Stripe.Path.Treasury.OutboundTransfer {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer {
        try await self.contract.treasury.outboundTransfers.get(outboundTransfer: self.outboundTransfer, StripeContracts9.Treasury.OutboundTransfers.Request.GetQuery(expand: expand))
    }

    public func cancel(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryOutboundTransfer {
        try await self.contract.treasury.outboundTransfers.cancel(
            outboundTransfer: self.outboundTransfer,
            StripeContracts9.Treasury.OutboundTransfers.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.OutboundTransfers.Request.Cancel(expand: expand)
        )
    }
}
