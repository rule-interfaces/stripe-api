public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedNotificationBannerFeatures: Hashable, Sendable, JSON.Coded {
        public var disableStripeUserAuthentication: Bool
        public var externalAccountCollection: Bool

        public init(disableStripeUserAuthentication: Bool, externalAccountCollection: Bool) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.externalAccountCollection = externalAccountCollection
        }
    }
}
