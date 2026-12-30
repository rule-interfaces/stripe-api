public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupAttemptPaymentMethodDetailsNaverPay: Hashable, Sendable, JSON.Coded {
        public var buyerId: String?

        public init(buyerId: String? = nil) {
            self.buyerId = buyerId
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupAttemptPaymentMethodDetailsPix: Hashable, Sendable, JSON.Coded {
        public var fingerprint: String?

        public init(fingerprint: String? = nil) {
            self.fingerprint = fingerprint
        }
    }
}
