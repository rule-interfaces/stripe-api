public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordAcssDebit: Hashable, Sendable, JSON.Coded {
        public var bankName: String?
        public var expectedDebitDate: String?
        public var fingerprint: String?
        public var institutionNumber: String?
        public var last4: String?
        public var mandate: String?
        public var transitNumber: String?

        public init(
            bankName: String? = nil,
            expectedDebitDate: String? = nil,
            fingerprint: String? = nil,
            institutionNumber: String? = nil,
            last4: String? = nil,
            mandate: String? = nil,
            transitNumber: String? = nil
        ) {
            self.bankName = bankName
            self.expectedDebitDate = expectedDebitDate
            self.fingerprint = fingerprint
            self.institutionNumber = institutionNumber
            self.last4 = last4
            self.mandate = mandate
            self.transitNumber = transitNumber
        }
    }
}
