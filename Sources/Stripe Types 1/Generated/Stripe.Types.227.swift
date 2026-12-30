public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedDisputesListFeatures: Hashable, Sendable, JSON.Coded {
        public var capturePayments: Bool
        public var destinationOnBehalfOfChargeManagement: Bool
        public var disputeManagement: Bool
        public var refundManagement: Bool
        public var smartDisputesManagement: Bool

        public init(capturePayments: Bool, destinationOnBehalfOfChargeManagement: Bool, disputeManagement: Bool, refundManagement: Bool, smartDisputesManagement: Bool) {
            self.capturePayments = capturePayments
            self.destinationOnBehalfOfChargeManagement = destinationOnBehalfOfChargeManagement
            self.disputeManagement = disputeManagement
            self.refundManagement = refundManagement
            self.smartDisputesManagement = smartDisputesManagement
        }
    }
}
