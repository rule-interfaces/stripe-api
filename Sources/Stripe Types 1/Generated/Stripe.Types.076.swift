public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingDisputeTreasury: Hashable, Sendable, JSON.Coded {
        public var receivedDebit: String
        public var debitReversal: String?

        public init(receivedDebit: String, debitReversal: String? = nil) {
            self.receivedDebit = receivedDebit
            self.debitReversal = debitReversal
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingPersonalizationDesignCarrierText: Hashable, Sendable, JSON.Coded {
        public var footerBody: String?
        public var footerTitle: String?
        public var headerBody: String?
        public var headerTitle: String?

        public init(footerBody: String? = nil, footerTitle: String? = nil, headerBody: String? = nil, headerTitle: String? = nil) {
            self.footerBody = footerBody
            self.footerTitle = footerTitle
            self.headerBody = headerBody
            self.headerTitle = headerTitle
        }
    }
}
