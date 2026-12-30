public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodCashapp: Hashable, Sendable, JSON.Coded {
        public var buyerId: String?
        public var cashtag: String?

        public init(buyerId: String? = nil, cashtag: String? = nil) {
            self.buyerId = buyerId
            self.cashtag = cashtag
        }
    }
}
