import Stripe_Contracts_7
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Sigma {
    public struct ScheduledQueryRun: Sendable {
        package let contract: StripeContracts.API
        package let scheduledQueryRun: String
    }
}

extension Stripe.Path.Sigma {
    public func scheduledQueryRun(_ scheduledQueryRun: String) -> Stripe.Path.Sigma.ScheduledQueryRun { .init(contract: contract, scheduledQueryRun: scheduledQueryRun) }
}

extension Stripe.Path.Sigma.ScheduledQueryRun {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.ScheduledQueryRun {
        try await self.contract.sigma.scheduledQueryRuns.get(scheduledQueryRun: self.scheduledQueryRun, StripeContracts7.Sigma.ScheduledQueryRuns.Request.GetQuery(expand: expand))
    }
}
