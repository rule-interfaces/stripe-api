public import Stripe_Calls_1
import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path {
    public struct Transfer: Sendable {
        package let contract: StripeContracts.API
        package let transfer: String
    }
}

extension Stripe.Path {
    public func transfer(_ transfer: String) -> Stripe.Path.Transfer { .init(contract: contract, transfer: transfer) }
}

extension Stripe.Path.Transfer {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.Transfer {
        try await self.contract.transfers.get(transfer: self.transfer, StripeContracts9.Transfers.Request.GetQuery(expand: expand))
    }

    public func update(
        description: String? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.Transfer {
        try await self.contract.transfers.update(
            transfer: self.transfer,
            StripeContracts9.Transfers.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Transfers.Request.Update(description: description, expand: expand, metadata: metadata)
        )
    }
}
