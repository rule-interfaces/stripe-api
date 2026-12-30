public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionAmountDetails: Hashable, Sendable, JSON.Coded {
        public var atmFee: Int64?
        public var cashbackAmount: Int64?

        public init(atmFee: Int64? = nil, cashbackAmount: Int64? = nil) {
            self.atmFee = atmFee
            self.cashbackAmount = cashbackAmount
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionNetworkData: Hashable, Sendable, JSON.Coded {
        public var authorizationCode: String?
        public var processingDate: String?
        public var transactionId: String?

        public init(authorizationCode: String? = nil, processingDate: String? = nil, transactionId: String? = nil) {
            self.authorizationCode = authorizationCode
            self.processingDate = processingDate
            self.transactionId = transactionId
        }
    }
}
