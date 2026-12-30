public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeviceAssetDeviceAssetResourceAndroidApk: Hashable, Sendable, JSON.Coded {
        public var packageName: String

        public init(packageName: String) {
            self.packageName = packageName
        }
    }
}
