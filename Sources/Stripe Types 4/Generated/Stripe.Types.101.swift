public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedNotificationBannerConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var features: Stripe.ConnectEmbeddedNotificationBannerFeatures

        public init(enabled: Bool, features: Stripe.ConnectEmbeddedNotificationBannerFeatures) {
            self.enabled = enabled
            self.features = features
        }
    }
}
