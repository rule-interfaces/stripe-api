public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSepaDebitPaymentsSettings: Hashable, Sendable, JSON.Coded {
        public var creditorId: String?

        public init(creditorId: String? = nil) {
            self.creditorId = creditorId
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedBaseConfigClaim: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var features: JSON

        public init(enabled: Bool, features: JSON) {
            self.enabled = enabled
            self.features = features
        }
    }
}
