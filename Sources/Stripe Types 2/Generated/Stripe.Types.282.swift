public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalPreferredDeviceAssetsV2ResourceAndroidApk: Hashable, Sendable, JSON.Coded {
        public var defaultLaunchApp: String?

        public init(defaultLaunchApp: String? = nil) {
            self.defaultLaunchApp = defaultLaunchApp
        }
    }
}
