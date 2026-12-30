public import Stripe_Contracts_7
public import Stripe_Types

extension Stripe.Path.Sigma {
    public struct ScheduledQueryRuns: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Sigma {
    public var scheduledQueryRuns: Stripe.Path.Sigma.ScheduledQueryRuns { .init(contract: contract) }
}

extension Stripe.Path.Sigma.ScheduledQueryRuns {
    public func list(
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil
    ) async throws(Stripe.Failure) -> StripeContracts7.Sigma.ScheduledQueryRuns.Reply.List {
        try await self.contract.sigma.scheduledQueryRuns.list(
            StripeContracts7.Sigma.ScheduledQueryRuns.Request.ListQuery(endingBefore: endingBefore, expand: expand, limit: limit, startingAfter: startingAfter)
        )
    }
}
