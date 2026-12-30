public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsCardNetworkToken: Hashable, Sendable, JSON.Coded {
        public var used: Bool

        public init(used: Bool) {
            self.used = used
        }
    }
}
