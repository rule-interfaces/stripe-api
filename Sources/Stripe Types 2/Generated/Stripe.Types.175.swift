public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsCardPresentOffline: Hashable, Sendable, JSON.Coded {
        public var storedAt: Int64?
        public var type: String?

        public init(storedAt: Int64? = nil, type: String? = nil) {
            self.storedAt = storedAt
            self.type = type
        }
    }
}
