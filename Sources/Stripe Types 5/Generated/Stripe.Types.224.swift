public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceNetworkDetails: Hashable, Sendable, JSON.Coded {
        public var cartesBancaires: Stripe.ThreeDSecureStandaloneResourceCartesBancaires?

        public init(cartesBancaires: Stripe.ThreeDSecureStandaloneResourceCartesBancaires? = nil) {
            self.cartesBancaires = cartesBancaires
        }
    }
}
