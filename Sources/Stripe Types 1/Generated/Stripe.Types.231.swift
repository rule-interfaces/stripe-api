public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedIssuingCardFeatures: Hashable, Sendable, JSON.Coded {
        public var cardManagement: Bool
        public var cardSpendDisputeManagement: Bool
        public var cardholderManagement: Bool
        public var spendControlManagement: Bool

        public init(cardManagement: Bool, cardSpendDisputeManagement: Bool, cardholderManagement: Bool, spendControlManagement: Bool) {
            self.cardManagement = cardManagement
            self.cardSpendDisputeManagement = cardSpendDisputeManagement
            self.cardholderManagement = cardholderManagement
            self.spendControlManagement = spendControlManagement
        }
    }
}
