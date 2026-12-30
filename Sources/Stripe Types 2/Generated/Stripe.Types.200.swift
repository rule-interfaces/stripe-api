public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordSamsungPay: Hashable, Sendable, JSON.Coded {
        public var buyerId: String?
        public var transactionId: String?

        public init(buyerId: String? = nil, transactionId: String? = nil) {
            self.buyerId = buyerId
            self.transactionId = transactionId
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordSatispay: Hashable, Sendable, JSON.Coded {
        public var transactionId: String?

        public init(transactionId: String? = nil) {
            self.transactionId = transactionId
        }
    }
}
