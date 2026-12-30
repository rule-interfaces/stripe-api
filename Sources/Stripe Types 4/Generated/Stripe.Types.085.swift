public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationAdditionalDetails: Hashable, Sendable, JSON.Coded {
        public var nameVerification: Stripe.InsightsResourcesPaymentEvaluationNameVerification?

        public init(nameVerification: Stripe.InsightsResourcesPaymentEvaluationNameVerification? = nil) {
            self.nameVerification = nameVerification
        }
    }
}
