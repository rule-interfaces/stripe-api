public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordSepaDebit: Hashable, Sendable, JSON.Coded {
        public var bankCode: String?
        public var branchCode: String?
        public var country: String?
        public var expectedDebitDate: String?
        public var fingerprint: String?
        public var last4: String?
        public var mandate: String?

        public init(
            bankCode: String? = nil,
            branchCode: String? = nil,
            country: String? = nil,
            expectedDebitDate: String? = nil,
            fingerprint: String? = nil,
            last4: String? = nil,
            mandate: String? = nil
        ) {
            self.bankCode = bankCode
            self.branchCode = branchCode
            self.country = country
            self.expectedDebitDate = expectedDebitDate
            self.fingerprint = fingerprint
            self.last4 = last4
            self.mandate = mandate
        }
    }
}
