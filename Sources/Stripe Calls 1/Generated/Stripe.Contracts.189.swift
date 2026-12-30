public import Stripe_Contracts_8
public import Stripe_Types
public import Stripe_Types_5

extension Stripe.Path.Terminal {
    public struct DeployPlans: Sendable {
        package let contract: StripeContracts.API
    }
}

extension Stripe.Path.Terminal {
    public var deployPlans: Stripe.Path.Terminal.DeployPlans { .init(contract: contract) }
}

extension Stripe.Path.Terminal.DeployPlans {
    public func list(
        deviceDeployGroup: String? = nil,
        endingBefore: String? = nil,
        expand: [String]? = nil,
        limit: Int64? = nil,
        startingAfter: String? = nil,
        status: [StripeContracts8.Terminal.DeployPlans.Request.ListQuery.Status]? = nil
    ) async throws(Stripe.Failure) -> StripeContracts8.Terminal.DeployPlans.Reply.List {
        try await self.contract.terminal.deployPlans.list(
            StripeContracts8.Terminal.DeployPlans.Request.ListQuery(
                deviceDeployGroup: deviceDeployGroup,
                endingBefore: endingBefore,
                expand: expand,
                limit: limit,
                startingAfter: startingAfter,
                status: status
            )
        )
    }

    public func create(
        deviceDeployGroup: String,
        mandatoryUpdateConfiguration: StripeContracts8.Terminal.DeployPlans.Request.Create.MandatoryUpdateConfiguration,
        description: String? = nil,
        deviceAssetVersionsToInstall: [String]? = nil,
        deviceAssetsToUninstall: [String]? = nil,
        expand: [String]? = nil,
        name: String? = nil,
        preferredDeviceAssets: StripeContracts8.Terminal.DeployPlans.Request.Create.PreferredDeviceAssets? = nil,
        rolloutPercentages: [Int64]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Stripe.Failure) -> Stripe.TerminalDeployPlan {
        try await self.contract.terminal.deployPlans.create(
            StripeContracts8.Terminal.DeployPlans.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            StripeContracts8.Terminal.DeployPlans.Request.Create(
                deviceDeployGroup: deviceDeployGroup,
                mandatoryUpdateConfiguration: mandatoryUpdateConfiguration,
                description: description,
                deviceAssetVersionsToInstall: deviceAssetVersionsToInstall,
                deviceAssetsToUninstall: deviceAssetsToUninstall,
                expand: expand,
                name: name,
                preferredDeviceAssets: preferredDeviceAssets,
                rolloutPercentages: rolloutPercentages
            )
        )
    }
}
