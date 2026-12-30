public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeployPlanDeployPlanResourceInstallationStatus: Hashable, Sendable, JSON.Coded {
        public var deviceAssetVersion: String
        public var progress: Stripe.TerminalDeployPlanDeployPlanResourceProgress

        public init(deviceAssetVersion: String, progress: Stripe.TerminalDeployPlanDeployPlanResourceProgress) {
            self.deviceAssetVersion = deviceAssetVersion
            self.progress = progress
        }
    }
}
