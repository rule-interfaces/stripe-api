public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsPaymentRecordNzBankAccount: Hashable, Sendable, JSON.Coded {
        public var bankCode: String
        public var bankName: String
        public var branchCode: String
        public var last4: String
        public var accountHolderName: String?
        public var expectedDebitDate: String?
        public var suffix: String?

        public init(bankCode: String, bankName: String, branchCode: String, last4: String, accountHolderName: String? = nil, expectedDebitDate: String? = nil, suffix: String? = nil) {
            self.bankCode = bankCode
            self.bankName = bankName
            self.branchCode = branchCode
            self.last4 = last4
            self.accountHolderName = accountHolderName
            self.expectedDebitDate = expectedDebitDate
            self.suffix = suffix
        }
    }
}
