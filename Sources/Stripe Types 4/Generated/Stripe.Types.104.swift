public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedPaymentMethodSettingsConfigClaim: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var features: Stripe.ConnectEmbeddedPaymentMethodSettingsFeatures

        public init(enabled: Bool, features: Stripe.ConnectEmbeddedPaymentMethodSettingsFeatures) {
            self.enabled = enabled
            self.features = features
        }
    }
}
