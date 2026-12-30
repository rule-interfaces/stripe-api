public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecureUsage: Hashable, Sendable, JSON.Coded {
        public var supported: Bool

        public init(supported: Bool) {
            self.supported = supported
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodCardPresentNetworks: Hashable, Sendable, JSON.Coded {
        public var available: [String]
        public var preferred: String?

        public init(available: [String], preferred: String? = nil) {
            self.available = available
            self.preferred = preferred
        }
    }
}
