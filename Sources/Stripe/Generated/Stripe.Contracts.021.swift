public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct Transactions: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Treasury {
    public var transactions: Stripe.Path.Treasury.Transactions { .init(contract: contract) }
}

extension Stripe.Path.Treasury.Transactions {
    public func list(
        financialAccount: String,
        created: StripeContracts9.Treasury.Transactions.Request.ListQuery.Created? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        orderBy: StripeContracts9.Treasury.Transactions.Request.ListQuery.OrderBy? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.Treasury.Transactions.Request.ListQuery.Status? = nil,
        statusTransitions: StripeContracts9.Treasury.Transactions.Request.ListQuery.StatusTransitions? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Treasury.Transactions.Reply.List {
        try await self.contract.treasury.transactions.list(
            StripeContracts9.Treasury.Transactions.Request.ListQuery(
                financialAccount: financialAccount,
                created: created,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                orderBy: orderBy,
                startingAfter: startingAfter,
                status: status,
                statusTransitions: statusTransitions
            )
        )
    }
}
