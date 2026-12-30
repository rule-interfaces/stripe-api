public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerBalanceResourceCashBalanceTransactionResourceFundedTransactionResourceBankTransferResourceJpBankTransfer: Hashable, Sendable, JSON.Coded {
        public var senderBank: String?
        public var senderBranch: String?
        public var senderName: String?

        public init(senderBank: String? = nil, senderBranch: String? = nil, senderName: String? = nil) {
            self.senderBank = senderBank
            self.senderBranch = senderBranch
            self.senderName = senderName
        }
    }
}
