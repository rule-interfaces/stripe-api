public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedInstantPayoutsPromotionFeatures: Hashable, Sendable, JSON.Coded {
        public var disableStripeUserAuthentication: Bool
        public var externalAccountCollection: Bool
        public var instantPayouts: Bool

        public init(disableStripeUserAuthentication: Bool, externalAccountCollection: Bool, instantPayouts: Bool) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
            self.externalAccountCollection = externalAccountCollection
            self.instantPayouts = instantPayouts
        }
    }
}
