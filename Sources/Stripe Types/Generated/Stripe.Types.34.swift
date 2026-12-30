public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryReceivedCreditsResourceLinkedFlows: Hashable, Sendable, JSON.Coded {
        public var creditReversal: String?
        public var issuingAuthorization: String?
        public var issuingTransaction: String?
        public var sourceFlow: String?
        public var sourceFlowDetails: Stripe.TreasuryReceivedCreditsResourceSourceFlowsDetails?
        public var sourceFlowType: String?

        @inline(never)
        public init(
            creditReversal: String? = nil,
            issuingAuthorization: String? = nil,
            issuingTransaction: String? = nil,
            sourceFlow: String? = nil,
            sourceFlowDetails: Stripe.TreasuryReceivedCreditsResourceSourceFlowsDetails? = nil,
            sourceFlowType: String? = nil
        ) {
            self.creditReversal = creditReversal
            self.issuingAuthorization = issuingAuthorization
            self.issuingTransaction = issuingTransaction
            self.sourceFlow = sourceFlow
            self.sourceFlowDetails = sourceFlowDetails
            self.sourceFlowType = sourceFlowType
        }
    }
}
