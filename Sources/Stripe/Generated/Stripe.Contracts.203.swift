public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Transfer {
    public struct Reversal: Sendable {
        package let contract: StripeContracts.API
        package let transfer: String
        package let id: String
    }
}

extension Stripe.Path.Transfer {
    public func reversal(_ id: String) -> Stripe.Path.Transfer.Reversal { .init(contract: contract, transfer: transfer, id: id) }
}

extension Stripe.Path.Transfer.Reversal {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TransferReversal {
        try await self.contract.transfers.reversals.get(transfer: self.transfer, id: self.id, StripeContracts9.Transfers.Reversals.Request.GetQuery(expand: expand))
    }

    public func update(expand: [String]? = nil, metadata: Stripe.Change<[String: String]>? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TransferReversal {
        try await self.contract.transfers.reversals.update(
            transfer: self.transfer,
            id: self.id,
            StripeContracts9.Transfers.Reversals.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Transfers.Reversals.Request.Update(expand: expand, metadata: metadata)
        )
    }
}
