public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct DebitReversals: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Treasury {
    public var debitReversals: Stripe.Path.Treasury.DebitReversals { .init(contract: contract) }
}

extension Stripe.Path.Treasury.DebitReversals {
    public func list(
        financialAccount: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        receivedDebit: String? = nil,
        resolution: StripeContracts9.Treasury.DebitReversals.Request.ListQuery.Resolution? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.Treasury.DebitReversals.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Treasury.DebitReversals.Reply.List {
        try await self.contract.treasury.debitReversals.list(
            StripeContracts9.Treasury.DebitReversals.Request.ListQuery(
                financialAccount: financialAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                receivedDebit: receivedDebit,
                resolution: resolution,
                startingAfter: startingAfter,
                status: status
            )
        )
    }

    public func create(receivedDebit: String, expand: [String]? = nil, metadata: [String: String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TreasuryDebitReversal {
        try await self.contract.treasury.debitReversals.create(
            StripeContracts9.Treasury.DebitReversals.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.DebitReversals.Request.Create(receivedDebit: receivedDebit, expand: expand, metadata: metadata)
        )
    }
}
