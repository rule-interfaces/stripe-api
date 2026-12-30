public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceEuBankTransfer: Hashable, Sendable, JSON.Coded {
        public var bic: String?
        public var ibanLast4: String?
        public var senderName: String?

        public init(bic: String? = nil, ibanLast4: String? = nil, senderName: String? = nil) {
            self.bic = bic
            self.ibanLast4 = ibanLast4
            self.senderName = senderName
        }
    }
}
