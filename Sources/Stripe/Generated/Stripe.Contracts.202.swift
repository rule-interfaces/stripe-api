public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types
public import Stripe_Types_7

extension Stripe.Path.Transfer {
    public struct Reversals: Sendable {
        package let contract: StripeContracts.API
        package let transfer: String
    }
}

extension Stripe.Path.Transfer {
    public var reversals: Stripe.Path.Transfer.Reversals { .init(contract: contract, transfer: transfer) }
}

extension Stripe.Path.Transfer.Reversals {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Transfers.Reversals.Reply.List {
        try await self.contract.transfers.reversals.list(
            transfer: self.transfer,
            StripeContracts9.Transfers.Reversals.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }

    public func create(
        amount: Int64? = nil,
        description: String? = nil,
        expand: [String]? = nil,
        metadata: Stripe.Change<[String: String]>? = nil,
        refundApplicationFee: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TransferReversal {
        try await self.contract.transfers.reversals.create(
            transfer: self.transfer,
            StripeContracts9.Transfers.Reversals.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Transfers.Reversals.Request.Create(amount: amount, description: description, expand: expand, metadata: metadata, refundApplicationFee: refundApplicationFee)
        )
    }
}
