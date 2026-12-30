public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputePaymentMethodDetailsKlarna: Hashable, Sendable, JSON.Coded {
        public var chargebackLossReasonCode: String?
        public var disputeId: String?
        public var reasonCode: String?

        public init(chargebackLossReasonCode: String? = nil, disputeId: String? = nil, reasonCode: String? = nil) {
            self.chargebackLossReasonCode = chargebackLossReasonCode
            self.disputeId = disputeId
            self.reasonCode = reasonCode
        }
    }
}
