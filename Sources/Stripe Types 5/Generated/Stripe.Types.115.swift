public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeployPlanDeployPlanResourceUninstallationStatus: Hashable, Sendable, JSON.Coded {
        public var deviceAsset: String
        public var progress: Stripe.TerminalDeployPlanDeployPlanResourceUninstallationStatusProgress

        public init(deviceAsset: String, progress: Stripe.TerminalDeployPlanDeployPlanResourceUninstallationStatusProgress) {
            self.deviceAsset = deviceAsset
            self.progress = progress
        }
    }
}
