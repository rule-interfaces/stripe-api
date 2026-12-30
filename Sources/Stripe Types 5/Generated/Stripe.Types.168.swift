public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionFleetData: Hashable, Sendable, JSON.Coded {
        public var cardholderPromptData: Stripe.IssuingTransactionFleetCardholderPromptData?
        public var purchaseType: String?
        public var reportedBreakdown: Stripe.IssuingTransactionFleetReportedBreakdown?
        public var serviceType: String?

        public init(
            cardholderPromptData: Stripe.IssuingTransactionFleetCardholderPromptData? = nil,
            purchaseType: String? = nil,
            reportedBreakdown: Stripe.IssuingTransactionFleetReportedBreakdown? = nil,
            serviceType: String? = nil
        ) {
            self.cardholderPromptData = cardholderPromptData
            self.purchaseType = purchaseType
            self.reportedBreakdown = reportedBreakdown
            self.serviceType = serviceType
        }
    }
}
