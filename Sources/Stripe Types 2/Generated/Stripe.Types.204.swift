public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordSwish: Hashable, Sendable, JSON.Coded {
        public var fingerprint: String?
        public var paymentReference: String?
        public var verifiedPhoneLast4: String?

        public init(fingerprint: String? = nil, paymentReference: String? = nil, verifiedPhoneLast4: String? = nil) {
            self.fingerprint = fingerprint
            self.paymentReference = paymentReference
            self.verifiedPhoneLast4 = verifiedPhoneLast4
        }
    }
}
