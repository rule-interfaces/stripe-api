public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct CreditReversals: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Treasury {
    public var creditReversals: Stripe.Path.Treasury.CreditReversals { .init(contract: contract) }
}

extension Stripe.Path.Treasury.CreditReversals {
    public func list(
        financialAccount: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        receivedCredit: String? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.Treasury.CreditReversals.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Treasury.CreditReversals.Reply.List {
        try await self.contract.treasury.creditReversals.list(
            StripeContracts9.Treasury.CreditReversals.Request.ListQuery(
                financialAccount: financialAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                receivedCredit: receivedCredit,
                startingAfter: startingAfter,
                status: status
            )
        )
    }

    public func create(
        receivedCredit: String,
        expand: [String]? = nil,
        metadata: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TreasuryCreditReversal {
        try await self.contract.treasury.creditReversals.create(
            StripeContracts9.Treasury.CreditReversals.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts9.Treasury.CreditReversals.Request.Create(receivedCredit: receivedCredit, expand: expand, metadata: metadata)
        )
    }
}
