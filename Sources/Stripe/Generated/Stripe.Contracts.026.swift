public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct InboundTransfer: Sendable {
        package let contract: StripeContracts.API
        package let inboundTransfer: String
    }
}

extension Stripe.Path.Treasury {
    public func inboundTransfer(_ inboundTransfer: String) -> Stripe.Path.Treasury.InboundTransfer { .init(contract: contract, inboundTransfer: inboundTransfer) }
}

extension Stripe.Path.Treasury.InboundTransfer {
    public func cancel(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer {
        try await self.contract.treasury.inboundTransfers.cancel(
            inboundTransfer: self.inboundTransfer,
            StripeContracts9.Treasury.InboundTransfers.Request.CancelHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.InboundTransfers.Request.Cancel(expand: expand)
        )
    }

    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryInboundTransfer {
        try await self.contract.treasury.inboundTransfers.get(inboundTransfer: self.inboundTransfer, StripeContracts9.Treasury.InboundTransfers.Request.GetQuery(expand: expand))
    }
}
