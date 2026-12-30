public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEmbeddedFinancialAccountTransactionsFeatures: Hashable, Sendable, JSON.Coded {
        public var cardSpendDisputeManagement: Bool

        public init(cardSpendDisputeManagement: Bool) {
            self.cardSpendDisputeManagement = cardSpendDisputeManagement
        }
    }
}
