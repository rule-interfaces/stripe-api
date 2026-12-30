public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReaderReaderResourceSoftware: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var deviceAssetVersions: [Stripe.Expandable<Stripe.TerminalDeviceAssetVersion>]?

        public init(version: String, deviceAssetVersions: [Stripe.Expandable<Stripe.TerminalDeviceAssetVersion>]? = nil) {
            self.version = version
            self.deviceAssetVersions = deviceAssetVersions
        }
    }
}
