public import Stripe_Calls_1
public import Stripe_Contracts_9
public import Stripe_Types

extension Stripe.Path.Treasury {
    public struct ReceivedCredits: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Treasury {
    public var receivedCredits: Stripe.Path.Treasury.ReceivedCredits { .init(contract: contract) }
}

extension Stripe.Path.Treasury.ReceivedCredits {
    public func list(
        financialAccount: String,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        linkedFlows: StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.LinkedFlows? = nil,
        startingAfter: String? = nil,
        status: StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery.Status? = nil
    ) async throws(Stripe.Failure) -> StripeContracts9.Treasury.ReceivedCredits.Reply.List {
        try await self.contract.treasury.receivedCredits.list(
            StripeContracts9.Treasury.ReceivedCredits.Request.ListQuery(
                financialAccount: financialAccount,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                linkedFlows: linkedFlows,
                startingAfter: startingAfter,
                status: status
            )
        )
    }
}
