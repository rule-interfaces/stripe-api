import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Terminal {
    public struct DeployPlan: Sendable {
        package let contract: StripeContracts.API
        package let deployPlan: String
    }
}

extension Stripe.Path.Terminal {
    public func deployPlan(_ deployPlan: String) -> Stripe.Path.Terminal.DeployPlan { .init(contract: contract, deployPlan: deployPlan) }
}

extension Stripe.Path.Terminal.DeployPlan {
    public func get(expand: [String]? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeployPlan {
        try await self.contract.terminal.deployPlans.get(deployPlan: self.deployPlan, StripeContracts8.Terminal.DeployPlans.Request.GetQuery(expand: expand))
    }

    public func activate(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeployPlan {
        try await self.contract.terminal.deployPlans.activate(
            deployPlan: self.deployPlan,
            StripeContracts8.Terminal.DeployPlans.Request.ActivateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeployPlans.Request.Activate(expand: expand)
        )
    }

    public func advance(targetRolloutPercentage: Int64, expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeployPlan {
        try await self.contract.terminal.deployPlans.advance(
            deployPlan: self.deployPlan,
            StripeContracts8.Terminal.DeployPlans.Request.AdvanceHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeployPlans.Request.Advance(targetRolloutPercentage: targetRolloutPercentage, expand: expand)
        )
    }

    public func pause(expand: [String]? = nil, idempotencyKey: String? = nil) async throws(Stripe.Failure) -> Stripe.TerminalDeployPlan {
        try await self.contract.terminal.deployPlans.pause(
            deployPlan: self.deployPlan,
            StripeContracts8.Terminal.DeployPlans.Request.PauseHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeployPlans.Request.Pause(expand: expand)
        )
    }
}
