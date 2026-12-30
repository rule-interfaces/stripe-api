public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct ReceivedDebits: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Treasury {
    public var receivedDebits: Stripe.Path.Treasury.ReceivedDebits { .init(contract: contract) }
}

extension Stripe.Path.Treasury.ReceivedDebits {
    public func list(
        financialAccount: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.Treasury.ReceivedDebits.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Treasury.ReceivedDebits.Reply.List {
        try await self.contract.treasury.receivedDebits.list(
            StripeContracts9.Treasury.ReceivedDebits.Request.ListQuery(
                financialAccount: financialAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                status: status
            )
        )
    }
}
