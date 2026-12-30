public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEnhancedEvidenceVisaCompellingEvidence3: Hashable, Sendable, JSON.Coded {
        public var priorUndisputedTransactions: [Stripe.DisputeVisaCompellingEvidence3PriorUndisputedTransaction]
        public var disputedTransaction: Stripe.DisputeVisaCompellingEvidence3DisputedTransaction?

        public init(
            priorUndisputedTransactions: [Stripe.DisputeVisaCompellingEvidence3PriorUndisputedTransaction],
            disputedTransaction: Stripe.DisputeVisaCompellingEvidence3DisputedTransaction? = nil
        ) {
            self.priorUndisputedTransactions = priorUndisputedTransactions
            self.disputedTransaction = disputedTransaction
        }
    }
}
