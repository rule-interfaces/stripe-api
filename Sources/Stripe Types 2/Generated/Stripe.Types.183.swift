public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordAuBecsDebit: Hashable, Sendable, JSON.Coded {
        public var bsbNumber: String?
        public var expectedDebitDate: String?
        public var fingerprint: String?
        public var last4: String?
        public var mandate: String?

        public init(bsbNumber: String? = nil, expectedDebitDate: String? = nil, fingerprint: String? = nil, last4: String? = nil, mandate: String? = nil) {
            self.bsbNumber = bsbNumber
            self.expectedDebitDate = expectedDebitDate
            self.fingerprint = fingerprint
            self.last4 = last4
            self.mandate = mandate
        }
    }
}
