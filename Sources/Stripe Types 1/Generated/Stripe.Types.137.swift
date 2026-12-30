public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNotesPaymentRecordRefund: Hashable, Sendable, JSON.Coded {
        public var paymentRecord: String
        public var refundGroup: String

        public init(paymentRecord: String, refundGroup: String) {
            self.paymentRecord = paymentRecord
            self.refundGroup = refundGroup
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSessionResourceComponentsResourceActiveEntitlements: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
