public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedPaymentMethodSettingsFeatures: Hashable, Sendable, JSON.Coded {
        public var disableStripeUserAuthentication: Bool

        public init(disableStripeUserAuthentication: Bool) {
            self.disableStripeUserAuthentication = disableStripeUserAuthentication
        }
    }
}
