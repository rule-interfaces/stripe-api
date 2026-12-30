public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceGbBankTransfer: Hashable, Sendable, JSON.Coded {
        public var accountNumberLast4: String?
        public var senderName: String?
        public var sortCode: String?

        public init(accountNumberLast4: String? = nil, senderName: String? = nil, sortCode: String? = nil) {
            self.accountNumberLast4 = accountNumberLast4
            self.senderName = senderName
            self.sortCode = sortCode
        }
    }
}
