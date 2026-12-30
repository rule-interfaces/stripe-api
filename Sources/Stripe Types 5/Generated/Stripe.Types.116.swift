public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeviceAssetVersionDeviceAssetVersionResourceAndroidApk: Hashable, Sendable, JSON.Coded {
        public var appReview: Stripe.TerminalDeviceAssetVersionDeviceAssetVersionResourceAppReview
        public var versionCode: Int64?
        public var versionName: String?

        public init(appReview: Stripe.TerminalDeviceAssetVersionDeviceAssetVersionResourceAppReview, versionCode: Int64? = nil, versionName: String? = nil) {
            self.appReview = appReview
            self.versionCode = versionCode
            self.versionName = versionName
        }
    }
}
