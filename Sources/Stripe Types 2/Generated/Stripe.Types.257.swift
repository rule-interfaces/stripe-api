public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionCodeCurrencyOption: Hashable, Sendable, JSON.Coded {
        public var minimumAmount: Int64

        public init(minimumAmount: Int64) {
            self.minimumAmount = minimumAmount
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupAttemptPaymentMethodDetailsBlik: Hashable, Sendable, JSON.Coded {
        public var buyerId: String?

        public init(buyerId: String? = nil) {
            self.buyerId = buyerId
        }
    }
}
