public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordKakaoPay: Hashable, Sendable, JSON.Coded {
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
    public struct PaymentMethodDetailsPaymentRecordMomo: Hashable, Sendable, JSON.Coded {
        public var fingerprint: String?
        public var mandate: String?

        public init(fingerprint: String? = nil, mandate: String? = nil) {
            self.fingerprint = fingerprint
            self.mandate = mandate
        }
    }
}
