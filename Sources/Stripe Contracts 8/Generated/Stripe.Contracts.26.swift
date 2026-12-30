public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StripeContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Terminal: Terminal.Interface, Sendable {
        public protocol Interface {
            var configurations: StripeContracts8.Terminal.Configurations { get }
            var connectionTokens: StripeContracts8.Terminal.ConnectionTokens { get }
            var deployPlans: StripeContracts8.Terminal.DeployPlans { get }
            var deviceAssetVersions: StripeContracts8.Terminal.DeviceAssetVersions { get }
            var deviceAssets: StripeContracts8.Terminal.DeviceAssets { get }
            var deviceDeployGroups: StripeContracts8.Terminal.DeviceDeployGroups { get }
            var locations: StripeContracts8.Terminal.Locations { get }
            var onboardingLinks: StripeContracts8.Terminal.OnboardingLinks { get }
            var readers: StripeContracts8.Terminal.Readers { get }
            var refunds: StripeContracts8.Terminal.Refunds { get }
        }
    }
}

extension StripeContracts8.Terminal: HTTP.Interface {}
