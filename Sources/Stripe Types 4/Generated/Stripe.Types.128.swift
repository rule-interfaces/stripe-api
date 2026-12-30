public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsResourcesPaymentEvaluationRejected: Hashable, Sendable, JSON.Coded {
        public var card: Stripe.InsightsResourcesPaymentEvaluationRejectedCard?

        public init(card: Stripe.InsightsResourcesPaymentEvaluationRejectedCard? = nil) {
            self.card = card
        }
    }
}
