public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedPaymentDisputesFeatures: Hashable, Sendable, JSON.Coded {
        public var destinationOnBehalfOfChargeManagement: Bool
        public var disputeManagement: Bool
        public var refundManagement: Bool
        public var smartDisputesManagement: Bool

        public init(destinationOnBehalfOfChargeManagement: Bool, disputeManagement: Bool, refundManagement: Bool, smartDisputesManagement: Bool) {
            self.destinationOnBehalfOfChargeManagement = destinationOnBehalfOfChargeManagement
            self.disputeManagement = disputeManagement
            self.refundManagement = refundManagement
            self.smartDisputesManagement = smartDisputesManagement
        }
    }
}
