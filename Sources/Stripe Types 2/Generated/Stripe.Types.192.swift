public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordMultibanco: Hashable, Sendable, JSON.Coded {
        public var entity: String?
        public var reference: String?

        public init(entity: String? = nil, reference: String? = nil) {
            self.entity = entity
            self.reference = reference
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordNaverPay: Hashable, Sendable, JSON.Coded {
        public var buyerId: String?
        public var transactionId: String?

        public init(buyerId: String? = nil, transactionId: String? = nil) {
            self.buyerId = buyerId
            self.transactionId = transactionId
        }
    }
}
