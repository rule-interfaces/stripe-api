public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordWechatPay: Hashable, Sendable, JSON.Coded {
        public var fingerprint: String?
        public var location: String?
        public var reader: String?
        public var transactionId: String?

        public init(fingerprint: String? = nil, location: String? = nil, reader: String? = nil, transactionId: String? = nil) {
            self.fingerprint = fingerprint
            self.location = location
            self.reader = reader
            self.transactionId = transactionId
        }
    }
}
