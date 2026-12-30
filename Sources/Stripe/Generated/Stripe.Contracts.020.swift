public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct TransactionEntries: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Treasury {
    public var transactionEntries: Stripe.Path.Treasury.TransactionEntries { .init(contract: contract) }
}

extension Stripe.Path.Treasury.TransactionEntries {
    public func list(
        financialAccount: String,
        created: StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.Created? = nil,
        effectiveAt: StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.EffectiveAt? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        orderBy: StripeContracts9.Treasury.TransactionEntries.Request.ListQuery.OrderBy? = nil,
        startingAfter: String? = nil,
        transaction: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Treasury.TransactionEntries.Reply.List {
        try await self.contract.treasury.transactionEntries.list(
            StripeContracts9.Treasury.TransactionEntries.Request.ListQuery(
                financialAccount: financialAccount,
                created: created,
                effectiveAt: effectiveAt,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                orderBy: orderBy,
                startingAfter: startingAfter,
                transaction: transaction
            )
        )
    }
}
