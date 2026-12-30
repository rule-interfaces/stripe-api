public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureStandaloneResourceCartesBancaires: Hashable, Sendable, JSON.Coded {
        public var avalgo: String
        public var cbExemption: String?
        public var cbScore: String?

        public init(avalgo: String, cbExemption: String? = nil, cbScore: String? = nil) {
            self.avalgo = avalgo
            self.cbExemption = cbExemption
            self.cbScore = cbScore
        }
    }
}
