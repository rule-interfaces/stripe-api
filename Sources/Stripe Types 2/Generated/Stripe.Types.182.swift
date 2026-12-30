public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordAlipay: Hashable, Sendable, JSON.Coded {
        public var buyerId: String?
        public var fingerprint: String?
        public var transactionId: String?

        public init(buyerId: String? = nil, fingerprint: String? = nil, transactionId: String? = nil) {
            self.buyerId = buyerId
            self.fingerprint = fingerprint
            self.transactionId = transactionId
        }
    }
}
