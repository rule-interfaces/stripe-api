public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryReceivedDebitsResourceLinkedFlows: Hashable, Sendable, JSON.Coded {
        public var debitReversal: String?
        public var inboundTransfer: String?
        public var issuingAuthorization: String?
        public var issuingTransaction: String?
        public var payout: String?
        public var topup: String?

        public init(debitReversal: String? = nil, inboundTransfer: String? = nil, issuingAuthorization: String? = nil, issuingTransaction: String? = nil, payout: String? = nil, topup: String? = nil) {
            self.debitReversal = debitReversal
            self.inboundTransfer = inboundTransfer
            self.issuingAuthorization = issuingAuthorization
            self.issuingTransaction = issuingTransaction
            self.payout = payout
            self.topup = topup
        }
    }
}
